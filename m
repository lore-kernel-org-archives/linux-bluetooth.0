Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499603;
	b=nSeRwHNig8I6f3255HFbFYujj6WF0Yk1neWaKmmF4aoOUqx/EO+HWVNfCIdf/s0LWJv3
	 sLxgqJaSALQSBIm18tJd+8x2leJGAs0FkTHn1jEzjmDw3wASDCaL7AWplgWtUVBEFvR9+
	 VaWr4LQ3FSdeeg9GAZN9y2SIpVAtUEncZ/PAudsEBl95MuS+zC94RNmYMJkQ+GZFanGly
	 9GL+dHJ2ZQ/bNFSmqs3A6C1XLFhKu0sMENE0nNO8DiJ2zo/THHicPX9XfD+2oiY6THLny
	 aczNIqRgZI63uWdg9KnkkvRKaKeOcFZ5dZp2vB4SmUB7QPHKy/rBD/I3uYUxYeIDGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499603;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=XnRtrzytW+1aouiAt+YmJ9B6GxcVWpX4H+gn54efpCE=;
	b=IFp86KRsCOigd2Kt7Flqmld2UYPxCx8noL7gas4NkSB7VLEwahdtLmzXCll1T8AMPczo
	 8bjyYzkgWShko6DNIb36OmW2ECP1P5qqKyiVSdgkO0HIGEIZjli6Ngm8U82Odt1GInZll
	 LklwnGIe4QgzdVISCsYKcazCX1J1g9UCcUE/5DDoXwR9ee4cj/u6C+KtCKeRieU1sG+ol
	 SRwGwmlspxk2aYLDSKy8VybhYW9TbdAQixMrK3sxpY64F6YTbpFRTljzpCbJIAkDWqndE
	 60sjM5tCYrbcque3Y3Egv3w3H5CmSyKV3qQdrmY2REKnaLeF9TJ22HbEbWEw8jLKxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=cdv8nrNa;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94927606A31D;
	Thu, 17 Dec 2026 09:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94927606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=cdv8nrNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=XnRtrzytW+1aouiAt+YmJ9B6GxcVWpX4H+gn54efpCE=; b=cdv8nrNaHiU2wLKPROi4DVCFDm
	MPKczmD+7t216Weh5ynZ662rwGi2w7UXZPbHnSJFoCV8kL2p2vLuMT70BKEKjXfkE5tWTAm3KyLxe
	NuFNRXG5swmnD8O+jBY5o7JpyNwXqAWodQ2/lKXhLfxPj53QUsUu3CODgF5jQsRDYoqetHDglCvvq
	T/XToTaImSaWIZ3jtQP8SQUW1gq5VdM8faSKSdXS9foSdSQcVlCRJtdGDClOWP33LfHYKNrXx68JY
	bu077HhueaySdCe+3uSdr9ofdk3iw5bUGLpjepF0jGI0Swzpf8/s5M6QU8o3tthd0KarteqP3WvEv
	yYjvsl5Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
 Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Thu, 17 Dec 2026 10:26:29 +0100
Message-ID: <kz7Q1nJbTLOTjb-D3q-yKg@sntech.de>
In-Reply-To: <20261216135757.2179563-4-weihong.guan@gmail.com>
References:
 <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 16. Dezember 2026, 14:57:56 Mitteleurop=C3=A4ische Normalzeit =
schrieb Weihong Guan:
> Document the Bluetooth part of the BCM43752, as found in the AP6275S
> module. It needs no driver data of its own, so allow it with
> brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.
>=20
> This takes over an earlier posting that added the compatible to the
> driver and the binding: the review asked for a binding that permits a
> fallback instead, which makes the driver change unnecessary.
>=20
> Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.=
nl/
> Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
> Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>

a number of subsystems don't want to pick patch series apart
but instead expect to apply all or nothing, and I think net is one
of them.

So I think it is better to send this one separately and link to it
from v2 of the board devicetree.


Heiko


