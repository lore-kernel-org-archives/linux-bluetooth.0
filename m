Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667971;
	b=YH4tc6h+WDzy7mMn646f4gfU6nW1Ew+HDYO7zx5YpobN8a4GTEWC9tiIF0AjIHE6REDl
	 Sph0ssZaLHkn3sDdvLI2+oqZdzqQBCzWXq2cZDHxg79HzeVS92BVdDHRJSC783vhxQ2MY
	 BmJ0MbDW3jhbEHnJYBp+8chIIighpOt69TLUEkkB+m5fGQoIRhA1ccdjA+eVr4sHEodBj
	 rQZgZLS+Q2OuqzsRaqIiGl1c4GUPG1KapzlDLNsRo4dsFShNww5gWYfZa5sKebAwZNr7f
	 k883NJVGGIs4f2B71opT8n1OHOvlWuryPxqW4own5MUtL8MsYH54gEyDZfFCIabg3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667971;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JBOo/3wEWNLPRpxqYy3AsVI8L/riP+ITPWEYXxhkU48=;
	b=3zVmwhAEAeEECidDsHZ4SwvftsWuK1gTKRi2akkYuG167x3Vy4OFjIRQMV1bWmFfwIwp
	 WqNwj8wzFM0WBe6mt5LgM24D62kTQqM90MSXMYzmbi9ANNcAbY7//wkdZsgFkgxuTIZAU
	 Arnvf2a3Sw6iZul6ArLl16D+iJWrWmadmxD7bQxp6wuMDHui9jlfY57tkhMPUxmol4Djq
	 RcS8HcmlhCfpe3uSCL30laYL6sUpCMvzYiXLf4AoVRTF2JZPGBXeIZgrofsiYuh7IkrdI
	 dOUDVhn6QRU85H6LD1FxBPmMvCNp9YldcTNM8swEDiXxO3sC+JbVPButlPZNL2e8B1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMtzTrLP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9DF606A6A7;
	Mon,  7 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMtzTrLP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7DA1F00A1D;
	Mon,  7 Dec 2026 18:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667971;
	bh=JBOo/3wEWNLPRpxqYy3AsVI8L/riP+ITPWEYXxhkU48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cMtzTrLP1fYCnmLF33CB64idBoeDy8GLTjBn/fdAelb750AdDv360bUUUZvwoUmUV
	 3b+cBirtqAA6Z+ow4T/mCzDQbRDo3jRGl35nITjmdUs7f1MV8pvc4zDbTZy4SsOsWr
	 UDVSz6PEP3r6cJXFnxSPnn51nIYIHWfWERm57F1H6bqnmTqQ6R5vXOlgkSMtNfPt8Y
	 hS8G5ZgyackBJxZm+Ni4B3RmNhA9oEOLD0s3teEzzgtNcs6JleRDWoLYLx7wvkITdU
	 xH6DdBvYmIz04hKCM6yuU1RuMg4DJNCcyYuKHHs+JqW4+hGIAdu9996meqCFfFfhkj
	 Hxu+SjTcyIjog==
Date: Mon, 7 Dec 2026 10:26:09 -0800
From: Drew Fustini <fustini@kernel.org>
To: luiz.dentz@gmail.com
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <axb6QRZYa_D93MUA@thelio>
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

Hi Luiz, I would normally take the dts through thead-dt-for-next once I
see the driver applied. Mark resolved in linux-next for now [1], but I
think there will be a conflict when Linus handles the net and soc tree
pull requests.

Do you want to drop patch 2/2?

I could fix it up and apply it to thead-dt-for-next. If next is clean,
then I could send a new pull request to the soc tree.

Thanks,
Drew

[1] https://lore.kernel.org/lkml/axbH-EbikAWVQaf5@sirena.org.uk/
