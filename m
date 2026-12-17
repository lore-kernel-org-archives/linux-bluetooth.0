Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537443;
	b=JUZjUd3DVrgiGAPa9hFvs4D7oMlYwE9aQZXLBuTuHiHsmKRrXuGBB2LnLxnlLtGM3cVF
	 4muBtvcMhLX+GBmndlVBV8efW3+KtueLTLCHACfWM6E8eYWRxvZG7pBq8Zo+WeTBm4Ys6
	 JtiJTStdVFJdREMMDgL95AuvUliWr/b1FeJwDFD86jTmdhhdrMi4vkaluZRgo8YWn0mmo
	 3neSk6P+II7kQvdOH9ce29dFAWCf7NS1emb7bn+WQQA/wWFwi07WUtdRNt8JOBquq+pRa
	 R0CbzwzUnuBK9+3sHzY2s2sio08+u07kiCz2u6Ejspg8eyb++6YiAvE9lKWVcgXXNuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537443;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aUaK8ogZ1V51q0Ptx1YDarsSpOcZaV8J455WqiH/L00=;
	b=4W/X2P7cJGTHVZQI0CJYZY389auCXidSY1e3r4G+poV1ukOGdXbCcX7HyMAgxHhc0W2O
	 BJbwsxHBx0HuE+PrTriMCN0erSPAFrK0EzDuUHuPqhgi59o9EDnUAEqR4eKQ9dRXIsc0V
	 5Nuwrjz+hLmrj/D5/dEbhUlRAkzj0xJHojQwSGAM31OpdD716tabdN+5h22Ov9Gg0PEpZ
	 W7YjRqn2K6Xmb7TLJgErARhmK5Sd2dJYm80HqFNp/NU5XEohGNfQ36hbVGNDb9orriIpD
	 WHJsnDoPzviCtDZgXoYGP60mGts6zAU4qg5RZkEyVDlQPEguarv9nEY21w8x0PF/7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWWoTngM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10304606A31D;
	Thu, 17 Dec 2026 19:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWWoTngM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FE61F000D9;
	Thu, 17 Dec 2026 19:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537442;
	bh=aUaK8ogZ1V51q0Ptx1YDarsSpOcZaV8J455WqiH/L00=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CWWoTngMO/fbSB7iPotvte5krFf16MtrMk4WmyD/dADQzySVkAIYwsO5uB6r4+1qn
	 pTWuyh81s+ZpSLnt27iNSU3Zf8koysQqwMbogEw+BTLL6NxzLVAYQTch2WldBCJ3p4
	 wKBVzrbkRzGuYIQ8gm7LxOaGiA+BWlGOgkOUL5Krz16aSO4UeusAJ3qIWcG8Gv7DLA
	 UzCJiGvdOSgusa589iaoxBw1zRtGz0T2DQIf+Ky/XqL9dx+BvDk7v4OZxjuGjcR4hj
	 5myROhInJDEa4U8dxUN6AOOlA2ntvkkPaDka1rPW+7Y/QPXXMr7c2njhLXF0MoakGw
	 de659sOLqZQjw==
Date: Thu, 17 Dec 2026 19:57:18 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Message-ID: <20261217-rebuild-refund-e950bc20a146@spud>
References: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="A8Jqp3Hx2GaL+Rgp"
Content-Disposition: inline
In-Reply-To: <20261217165157.2284544-1-weihong.guan@gmail.com>

--A8Jqp3Hx2GaL+Rgp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--A8Jqp3Hx2GaL+Rgp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ+ngAKCRB4tDGHoIJi
0n1LAP9PnE0t3tF8ZcyjrxlEzpvlXSnHXO7WWimXorgeXYU9mgD9FRCkiV68dG07
XQ/OhK/v2HclQnt5L4j8iRUSNHlJyg8=
=O2NU
-----END PGP SIGNATURE-----

--A8Jqp3Hx2GaL+Rgp--
