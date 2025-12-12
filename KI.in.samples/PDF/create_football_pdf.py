from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas
from PIL import Image, ImageDraw
import os

def create_football_image(filename="football.png", size=400):
    """Erstellt ein einfaches Fußballbild"""
    # Bild mit weißem Hintergrund erstellen
    img = Image.new('RGB', (size, size), 'white')
    draw = ImageDraw.Draw(img)
    
    # Äußerer schwarzer Kreis (Fußball-Umriss)
    margin = 20
    draw.ellipse([margin, margin, size-margin, size-margin], outline='black', width=3)
    
    # Fußball mit schwarzen Fünfecken und weißen Sechsecken
    center = size // 2
    
    # Zentrales schwarzes Fünfeck
    pentagon_size = 40
    draw.regular_polygon((center, center - 30, pentagon_size), 5, rotation=0, fill='black')
    
    # Fünf schwarze Fünfecke um das Zentrum herum
    import math
    for i in range(5):
        angle = math.radians(i * 72 - 90)
        x = center + int(80 * math.cos(angle))
        y = center + int(80 * math.sin(angle))
        draw.regular_polygon((x, y, pentagon_size * 0.8), 5, rotation=i*72, fill='black')
    
    # Zusätzliche schwarze Fünfecke für realistischeren Look
    for i in range(5):
        angle = math.radians(i * 72 - 54)
        x = center + int(140 * math.cos(angle))
        y = center + int(140 * math.sin(angle))
        draw.regular_polygon((x, y, pentagon_size * 0.7), 5, rotation=i*72+36, fill='black')
    
    # Bild speichern
    img.save(filename)
    print(f"Fußballbild erstellt: {filename}")
    return filename

def create_pdf_with_football(pdf_filename="fussball.pdf"):
    """Erstellt eine PDF-Datei mit einem Fußballbild"""
    # Fußballbild erstellen
    image_filename = "football_temp.png"
    create_football_image(image_filename)
    
    # PDF erstellen
    c = canvas.Canvas(pdf_filename, pagesize=A4)
    width, height = A4
    
    # Titel hinzufügen
    c.setFont("Helvetica-Bold", 24)
    c.drawCentredString(width / 2, height - 80, "Fußball")
    
    # Fußballbild in die Mitte der Seite einfügen
    image_size = 300
    x = (width - image_size) / 2
    y = (height - image_size) / 2 - 50
    
    c.drawImage(image_filename, x, y, width=image_size, height=image_size)
    
    # PDF speichern
    c.save()
    print(f"PDF erstellt: {pdf_filename}")
    
    # Temporäres Bild löschen
    if os.path.exists(image_filename):
        os.remove(image_filename)
        print(f"Temporäres Bild gelöscht: {image_filename}")

if __name__ == "__main__":
    # PDF im aktuellen Verzeichnis erstellen
    create_pdf_with_football("fussball.pdf")
    print("Fertig! Die PDF-Datei wurde im aktuellen Verzeichnis gespeichert.")
