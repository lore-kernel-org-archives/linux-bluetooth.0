Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707790;
	b=KPFYoKrvdeTF35ri8iR0uDfCmou0ng1DkU3hjvS//pTgcZUv3DehD+9dj+6Tn7ONbSy+
	 X8iqjnxmgojwwTMyUrcknj7eTE6F1RM6zLDtD0OQ39oiEO/R2xfAjjaWsneIfurO1yOsk
	 ZJzyiu0VR4CQyfuH7zwj0IlyUPMSW06S4HrAWNJMRQKA771bIPR73M+9xt499cGNeRfLn
	 Vg9xTpV2NzvBPdW9GXce5octVZzD1DxF0fmE+tFWYIliwPE3QtI+SjMKT63JWkvOki/x6
	 osH0FGDmw11TX4frX8WCl0ariTFZx4+OrLkM3GOkKNR/Daft5JzxLGhWJ0qFHxoXzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707790;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m97PxQZF6cPiFiTL8KPsW91T4JNZWUpj8IgaST5kOFc=;
	b=4LwGT9E730mpB1BE0/6He+0t+f6p8ykAq6axGRACQ3GyehO5nUd2ooNO70Z5plHnCsil
	 exN0Pc2xa7za6f3TBeSRkXXMr227h9i2GDLLFTjlsrQ3G7DQblW6qtzNgT5BAE+JTuT/l
	 XHAvBK4KSCaqb5BBUsiVM+ftdJakRGS+0HChipljYbUmGvmr6M95134lmWwBgAmTHD0PU
	 Z9fka4o/kdx5rJET1Xpu8raSkFbBntkwvfjjP3WswxHw9pjgbL3HK9B/GHcx9mvYlwGZF
	 9TLrTn/91D1YfALkrPG0VPpjSyU4dxffC2F8YkCxTed044e5FnIlnFaq1DVEwKG7rgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxXOgLr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B81606A32F;
	Sat, 19 Dec 2026 19:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxXOgLr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2FD1F000D9;
	Sat, 19 Dec 2026 19:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707789;
	bh=m97PxQZF6cPiFiTL8KPsW91T4JNZWUpj8IgaST5kOFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HxXOgLr3L853McOxj123GI4mLJLMlXYySvrVHnfIQQw+ZOQNs3tBfg7w0GtKym4vM
	 jO62sQ2s9qlZ3lB+OZfJNs3yOIVdEnxqQrhbe544kz7j6VBWsxGhQUiEItvXhJEXOE
	 0y4ncwEx2r6Z+dpml2huA9f6Lsvvohw4tZJSyXlyltIdrUuUxiten6/yxuJ3abueTg
	 Hu8f7BdLqLG6Jd7xyzU7mbp1qbHokMOUSqvLwjBBE2VG07JhyhgSwWKtp8+C7RSzvv
	 pj3ckLzHIp6gNGxFP6wuOIDSuDueGOp/YnAzT7xE4lH3DxkzvNTPcrg5knSkCdb13B
	 R8GfCTFu8cMag==
Date: Sat, 19 Dec 2026 11:16:28 -0800
From: Drew Fustini <fustini@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	patchwork-bot+bluetooth@kernel.org,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	guoren@kernel.org, wefu@redhat.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <aybYDE5KBLtiWQbb@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
 <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>
 <ayBwOFS94cq/0Px/@x1>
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
In-Reply-To: <ayBwOFS94cq/0Px/@x1>

On Mon, Dec 14, 2026 at 02:39:52PM -0800, Drew Fustini wrote:
> On Wed, Dec 09, 2026 at 07:35:08AM +0100, Krzysztof Kozlowski wrote:
> > On 04/12/2026 17:10, patchwork-bot+bluetooth@kernel.org wrote:
> > > Hello:
> > > 
> > > This series was applied to bluetooth/bluetooth-next.git (master)
> > > by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> > > 
> > > On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> > >> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> > >> and bluetooth. Wifi is already enabled for this board. The bluetooth
> > >> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> > >> interface is currently not used because of missing I2S drivers for the
> > >> SOC and may be added with a later patch.
> > >>
> > >> This patch set enables bluetooth.
> > >>
> > >> [...]
> > > 
> > > Here is the summary with links:
> > >   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
> > >     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
> > >   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> > >     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> > > 
> > 
> > Please do not take DTS patches. This probably should not have been
> > reviewed by Drew, but nevertheless, DTS is different subsystem and MUST
> > stay independent of driver code.
> 
> Hi Luiz,
> 
> Sorry that my Rb mave have caused confusion. Please drop the dts patch:
> 
> [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> 
> Otherwise there will be a conflict during the merge window.

Luiz - sorry about the noise. I missed that the dts patch was already
dropped from bluetooth-next when I sent this. Thanks for taking care of
that!

Thomas - I will apply patch 2/2 to thead-dt-for-next after v7.5-rc1.

Thanks,
Drew
