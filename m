Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535758;
	b=iXnazYP3NAOOMctE5JLw1WZ70bWAyMDPpPj4MkduuLQEn4cvu/IdCZGPMBywAiEo3sH3
	 zDWFD+RRpvdkPA9Nm43XOEHR90eSI374a6B5USm8orrCgT0hmeXDn2wygEYZG+GMjso6u
	 iN4inFJR+Jgq3QolxvxuL1uR5X0ClzS79A5mzNyVvzpS/B45rTJkiRo6anrS834QRZyrO
	 txHi85BdFiozpQSpyrcPDza+bic45kItOPhvjHe5ypDQ80s/2CebfqTeJjfe/Bz1Z3qvt
	 5JybJfpliVZ1iO4mxXInJggXfUtfVcnG5Cb8VHxGqPAkiuWnhULsdZif3cIKIByrTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j1Jt/xrZrSYtPW6mHDupgXNHQXpI/FuIbwu+voxdHzM=;
	b=2DJUjaPxX9cY6UZkTwkNWV5yLbd+CxNphOUbeTqQp1hDsnENPRxqP8q0lX8a8+Fm98nU
	 pEGJW7swNMhzXkxqXyV2np/ZGaRismjFz3aSsez+ZJb/a7mXkA6Hn6RYDqvJMAvrF3pwy
	 iWY0nhi6tt3Dd1g2BD+AA2bZpxKDeGzlWgv04TFIheycDqDKXAI97qUja9Fl3jNZmTLKr
	 f83oZCrJpm7Qiz4Fg7Xf9uRn17OdMRaZSIqlJffvLhkmHovW2bo4hR+S2QRtNhKhj24N1
	 +dApcAiLZ4ytuZKaYVVmr+iL16dwPr28KdqnODL73N/RaA/KEbnw20kc8AFmD2bZkeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiiHgPZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4A1606A69C;
	Thu, 17 Dec 2026 19:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiiHgPZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1BF1F000D9;
	Thu, 17 Dec 2026 19:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535758;
	bh=j1Jt/xrZrSYtPW6mHDupgXNHQXpI/FuIbwu+voxdHzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QiiHgPZXuCdh1VvZymBg+aHKsufkxves6jfQ6CswHm+X5wGG6Qkp9Wg7vEgKYYUIA
	 xHrq70THmw5vXv6m0ymUl4fTprY+Rhj5qFD/6JUQag+S/mvHMKEuRwrCbFSNTnkjDk
	 74BifL9xFggTEOHXj1nUFdUlsy3kPrUT4WTfRN7cpRpJzx7uBEw0on3s6TcnA9tIZn
	 qPfIONNiUFTgOn/YEzC+vdYmXGOQf8WFts9zLYIwHztSGD8wsDVFic1FERguSCgiIg
	 YeekhOlhtnpw2MdItUSWqL7S62SD23jLshNonqCerSwsvo8qIOz7bAkivVEQjSiECz
	 gFkMTWL95rJyA==
Date: Thu, 17 Dec 2026 19:29:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Message-ID: <20261217-moisten-provable-1ba66fd90543@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-2-weihong.guan@gmail.com>
 <20261216-scotch-richness-b5003fe6564e@spud>
 <20261217020610.2225085-1-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="C2LdtsnqN2NNNVL5"
Content-Disposition: inline
In-Reply-To: <20261217020610.2225085-1-weihong.guan@gmail.com>

--C2LdtsnqN2NNNVL5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 02:06:06AM +0000, Weihong Guan wrote:
> On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> > Compatibles should be for the company, not the brand.
> > Company appears to be called "Gedu Information Technology (Shanghai)"
> > not GEDU Tech.
> > We typically use the website url for compatibles in these kinds of
> > situations, so this would become "nanoland,.*"
>=20
> Thanks, that makes sense. The website is nanocode.cn, so I take it you
> mean "nanocode,.*"? Then v2 would have:

Yup, I meant nanocode of course.. Sorry.

>=20
>   "^nanocode,.*":
>     description: <registered English name> (YourLand)
>=20
> with the company's exact registered name, which I'm checking with them.
> 2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
> compatible and rk3588-nanocode-codebook.dts; the model string stays
> "YourLand CodeBook", as that is the product's name.
>=20
> I'll wait for the rest of the review before sending v2.
>=20
> Thanks,
> Weihong

--C2LdtsnqN2NNNVL5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4BgAKCRB4tDGHoIJi
0mp4AQDT7aXGYIca54v+VqbBxKNyh81HQte0RHRUnrdklYLHygEAlcjE0knY/U9m
BRUEpLOGbEm6VpDUSpxOxhd7PoN0hAU=
=Opyy
-----END PGP SIGNATURE-----

--C2LdtsnqN2NNNVL5--
