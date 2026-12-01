Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084514;
	b=KDB7PNkeLVlqxw/c7HuTDX+XhV/+eg091VBCKsDP605zH/kFQO8TO/v2mQwSFxx6Vohh
	 jvS9nrpMRiuwN4iW6WF6oGxJLoRHkqawLKetGxh0gZK1KZII45awN4GeZDsVhpZk4avpP
	 3wBG0eIngRchdEsa2hvROAWMXgrteKiY70WXFdIZ9a/yEieWwkerGWTou5qdYUcY563fk
	 TR9hNH9fRePzUqjvKnOc38AVTWdqVdxcC3CnnSjwGLz2A+AajPiHJph+XIt+pn57BmMC0
	 MYE4mkrA4qgA0SQkePmcfHqqmUVfDq8UVIJh5ZIeoTDShxEjDTwuDX+cM7vQL9sncaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084514;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6IvhqM+HPHp+1sUHvJy09JKjtjBbeT/nlKZvMhEjcts=;
	b=iTXrOSpYedyyuliHCIA2l6GfvaMKbReNxonVA+DMCjVf44M3d42KVi3TqcDjiEkI8qyb
	 XTV7qnx4+K8SgQIT5XmGUyGbrY1gvFy+gjYIbGQxqodtGhfju3bn7AnQ9/0Xa603NcsXJ
	 pJ0keBgKEBHblnt88F4hNpBEz8hJ1z90UjK+gSYdBB6i7SAszUH4xc0M3limjVPGsGzbV
	 hahfRz/M68GAqXnBObVaXy50kSKQF+UOcW62qHPSA1aTEltBaPEmtgyxoEkGIKj6vffhN
	 8pT6XV785P2iU5iPJZDhBnDuOZc6aolYFEgR1oEDMohW95AByjA0JItSln2WYbeWqAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bpw/r1WP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D58F606A31A;
	Tue,  1 Dec 2026 00:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpw/r1WP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79681F00893;
	Tue,  1 Dec 2026 00:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796084513;
	bh=6IvhqM+HPHp+1sUHvJy09JKjtjBbeT/nlKZvMhEjcts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bpw/r1WPAnjnf3XL3TmaLgaGenentRnkuy5lfwl9xJjBEK3TkxnQP7qPDKkmn9BSS
	 7lK46J8W+IWJuLMC4YGPYUnFMesFaBdk2/nN71kpSkvBcdmtBeIKkWyg8+95Z8Zo80
	 3nhiq2tT5jm8nHFNl7Iw2ekL9IrpFFHf+h2ju0VK+rqu389u3N4Ogijdpdz+6bZxYi
	 fSgEmaJ1jziGSjiMCF3fQGOoFVSoKLM5X9kwm2oywPSbd3EHxbSzg+DaALRGaUlQgh
	 eVLEA7ZNm8QzCu0CslXtobL37bIN8rKXfXQW2TD8NEO0+XvYf2zz2RTK4ImmcuSY0J
	 TOyHWqQNcq8wQ==
Date: Mon, 30 Nov 2026 16:21:52 -0800
From: Drew Fustini <fustini@kernel.org>
To: Thomas Gerner <thomas.gerner@muenchen-mail.de>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Bluetooth: btbcm: disable read tx power for
 BeagleV-Ahead
Message-ID: <aw4TINeydTOvlf+/@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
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
In-Reply-To: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>

On Mon, Nov 30, 2026 at 04:20:50PM +0100, Thomas Gerner wrote:
> The bluetooth module of the Ampak AP6203BM is identified by the btbcm
> driver as BCM4362A2.
> 
> Without this patch the hci driver prints this message:
> 
> Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
> Bluetooth: hci0: Opcode 0x204b failed: -38
> 
> To getbluetooth working it is necessary to disable reading of LE tx
> power on the BeagleV-Ahead board similar as for several other devices.
> 
> Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
> ---
> Changes in v3:
>  - As suggested by Drew Fustini use of_machine_compatible_match() for testing
> 
> No changes in v2
> 
>  drivers/bluetooth/btbcm.c | 9 +++++++++
>  1 file changed, 9 insertions(+)

Reviewed-by: Drew Fustini <fustini@kernel.org>

Marcel / Luiz: do you have any comments on this patch?

Thanks,
Drew
