Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798407;
	b=dhFBcTuRcxOckHhkLZ2qN+ClC/kBjptaASJZH0uYG9TSkCk/4hyBMPc8CfibCVjwujeg
	 2CUNKkzTYSXZkwE4ymEyKI0cLOo8XTIPRbNDX9SVUfSo4egymqJVl8+mHom3DiHYK5Edh
	 5Ldmp53W/4TTk1rwy7UL+fDdPKyKLGzxE7f0JhqHUcBM28E4d4FFOJ/9SXyKxXqzPEr+F
	 VxJPk/0jBrMeow08ibR+5tkUEVYhv3RqvpnCAc1xaUhPvh1gN3vo7anmlriNhK9jOSjJJ
	 zf3dZSyveAXLcB+WQ+gw1fEaOLXmbpz8FtTxFl7mpdfYfnhsFBhB7c0qx5qjmxPcN5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4ebHgTDUaQeE+cxkSKXvcfyQxsk2c0xYl0Qq+bkfCOQ=;
	b=vivfKSw493Evj1rqLj5gRtzYFT/F22SG6kyZngA31sMsluskuQ4pmijr2zOzNaW4x1zT
	 j3am50ASI5y1NCMUtNIJXz6DxlJwb11D5l8oiLIxOugDbBgOzgjdtVGle691YQ/3fCu7H
	 b+M7tXIc4ihZNHIKaStMEY98BesGWuE24xAAS4GqT/0gonPBco5G1XxN9UqSmx0GXA2QP
	 iGvfMuqwGrMWVMxJ/XnCOhOtpHNBiypezlyw1A1h8FxCX8au06cRuJ6OgC/PfZGfbT70h
	 j4VXqkgnvSeWmgWHTS8/ap/J16qvqzsJvIVoOMhcJcLUIeVIYoxUArDdoBrrcrpDAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQTzyvTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA38606A334;
	Wed,  9 Dec 2026 06:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQTzyvTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3221F00936;
	Wed,  9 Dec 2026 06:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798407;
	bh=4ebHgTDUaQeE+cxkSKXvcfyQxsk2c0xYl0Qq+bkfCOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hQTzyvTeN+bRTXnnhxRG57Pf7u9jR8JgAjLvpm7lZJ8WJbM7IOjzf9vIulL0Gs8jA
	 UMOJRgTZhnXDL6n0t/KUIW5D55xebj9RWAug213fPnL6w9MjuuRJWTB5MMIuoMnu78
	 AlXEi2BwQWizgBHlK0g5z/z5JOvH1YI9coG4UWIAt4E1iigpUOoOtCELmM4D7Vgl0p
	 fWa34QJsrp3r6a3mkltLWwp8pA5/qDFnfJuKuhO4rOOOAwLCkbxEluGr3YsFl6bLxI
	 2/wv/jeg0Jmhs05aO7fA6Uf6YaSTsOhFZJPJZhek0w1+CGJWVVUxDLunSLMkr6OVzD
	 er18MZlI/cCVg==
Date: Tue, 8 Dec 2026 22:40:06 -0800
From: Drew Fustini <fustini@kernel.org>
To: patchwork-bot+bluetooth@kernel.org, marcel@holtmann.org,
	luiz.dentz@gmail.com, luiz.von.dentz@intel.com
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <axj3xgZRUx3vhqSJ@x1gen8.tail89d63.ts.net>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>

On Fri, Dec 04, 2026 at 04:10:05PM +0000, patchwork-bot+bluetooth@kernel.org wrote:
> Hello:
> 
> This series was applied to bluetooth/bluetooth-next.git (master)
> by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> 
> On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> > The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> > and bluetooth. Wifi is already enabled for this board. The bluetooth
> > module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> > interface is currently not used because of missing I2S drivers for the
> > SOC and may be added with a later patch.
> > 
> > This patch set enables bluetooth.
> > 
> > [...]
> 
> Here is the summary with links:
>   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
>     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
>   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
>     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

Please drop the dts patch as I should take it through thead-dt-for-next
to avoid merge conflicts.

Thanks,
Drew
