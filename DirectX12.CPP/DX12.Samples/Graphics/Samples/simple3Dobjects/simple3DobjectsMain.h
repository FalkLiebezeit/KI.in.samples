#pragma once

#include "Common\StepTimer.h"
#include "Common\DeviceResources.h"
#include "Content\Sample3DSceneRenderer.h"

// Rendert Direct3D-Inhalte auf dem Bildschirm.
namespace simple3Dobjects
{
	class simple3DobjectsMain
	{
	public:
		simple3DobjectsMain();

		void CreateRenderers(const std::shared_ptr<DX::DeviceResources>& deviceResources);

		void Update();
		bool Render();

		void OnWindowSizeChanged();
		void OnSuspending();
		void OnResuming();
		void OnDeviceRemoved();

	private:
		// TODO: Durch Ihre eigenen Inhaltsrenderer ersetzen.
		std::unique_ptr<Sample3DSceneRenderer> m_sceneRenderer;

		// Schleifentimer wird gerendert.
		DX::StepTimer m_timer;
	};
}