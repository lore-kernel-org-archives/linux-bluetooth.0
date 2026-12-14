Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287994;
	b=LL1fHvl1OpFjDr1Tf5HfbWVNJ4Nigihut8kM6jjuHMmyxUryuiY8m5DMk0nMelcY4fnW
	 o0wCoKvfAvPfCn+XpQKj8JMvciEL+rnQaCc2x3VMpmKDuhHVyoCYwbaN/Yp+zqZzG1Tvk
	 7VBodbQL/CfXbldYJj9pvEVdv7NhbRi+UW4WW8ABzzdi62tUYEhTOnIWp9YkhLT50uRSV
	 S2kwYTKJTyTqyHgy5W6C2WmwkV0/H1GGz9+x6zWsnOWgIbAjKf6Csb9O4mi2SrGerLc07
	 PHDUCCZq9xnYTc3YH5LrOgaHh+qn19xQocpgfjlUW3udz52/k4cRATTVqG4e7WnurEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287994;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NZFyfJg9AFH70uBXgVPmEDU5DjgTRh2R25jXeYX4eRc=;
	b=wqmOW830pWOXD0BxR8B+ckj7GipQ+hpC6v2xQIRxfKt8TDXUyaRAQz5culq2Z3hnLGKL
	 V7N9kn/9ybYIg4vJGb1NBXni1GY1AzG7fuqfbfyxLCXArrxnouBplNQmIhgX6Zfsd3ezF
	 5oY8vgsuDiscJcsPvUCJ7l2PlM2hDksrCBjifM0z21Kzcv+La2WGM5CaCSH0ncHfB7fQz
	 +VfHigcR01yiv3XindDNpBtxfhlzj3iu4pEmdlBSi8LJ818e0WRzeWiOv4VegUeC5ByCV
	 qSSJMpgbjM1AYIZMk0+Y0klljtBSOBoJ7nc61+cJl1LiZyk6v6n2+SpxWDizxLAar2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxQ097lL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3A1606A31D;
	Mon, 14 Dec 2026 22:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxQ097lL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0EED1F00936;
	Mon, 14 Dec 2026 22:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287994;
	bh=NZFyfJg9AFH70uBXgVPmEDU5DjgTRh2R25jXeYX4eRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WxQ097lLr4kgHTykquHWySDhzdbh0GQVX42HTRUpa4dslk/w5YddcPKRboZ6do6WX
	 Cg0yGFm+uUYPqDBNQf4kRxVVbrmdWJoHliEW9Zn6/5yCbZp4etDOYvM0r7fOpTq1nB
	 tOMqGdr3ufwFtjBxKP/IINaoWO5BWkcGlzXTk0kLP9UURw5aWHxjbhNRHpggPphU54
	 vtenjwugNccfJf6PSWo71WFoWowhN0X/+iPo+B0DmHw+3ekeOjAPgC67Kw5wYCie+T
	 oe63I4Xt6o4uadH5DvYjAxmaRYMyE/FBPeg0P9qHeLP8WkIevWQVkHzc0lsAoMvk8o
	 25qyV6J3LzMxw==
Date: Mon, 14 Dec 2026 14:39:52 -0800
From: Drew Fustini <fustini@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	patchwork-bot+bluetooth@kernel.org,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <ayBwOFS94cq/0Px/@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
 <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>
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
In-Reply-To: <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>

On Wed, Dec 09, 2026 at 07:35:08AM +0100, Krzysztof Kozlowski wrote:
> On 04/12/2026 17:10, patchwork-bot+bluetooth@kernel.org wrote:
> > Hello:
> > 
> > This series was applied to bluetooth/bluetooth-next.git (master)
> > by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> > 
> > On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> >> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> >> and bluetooth. Wifi is already enabled for this board. The bluetooth
> >> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> >> interface is currently not used because of missing I2S drivers for the
> >> SOC and may be added with a later patch.
> >>
> >> This patch set enables bluetooth.
> >>
> >> [...]
> > 
> > Here is the summary with links:
> >   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
> >     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
> >   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> >     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> > 
> 
> Please do not take DTS patches. This probably should not have been
> reviewed by Drew, but nevertheless, DTS is different subsystem and MUST
> stay independent of driver code.

Hi Luiz,

Sorry that my Rb mave have caused confusion. Please drop the dts patch:

[v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

Otherwise there will be a conflict during the merge window.

Thanks,
Drew
