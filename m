Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446651;
	b=o9jStSr2muglVce6EGsjtFXMX4JtDvB+UTDoh7FLbqMYYrwo205QkFNtO5gWtArm0UG1
	 749ZC0KjfkcPrtjslEqTBXN6lM5l1Yl8PoJuCM9xj5ohxAkbqV1ivLt5NafGsomsf1KrE
	 hjKJN/hTT2GbwYYbuxORABNtJCJI86s6xtltwP/TiyGEjCMzuIToGqdhPj6bxa0RSP+t9
	 ej1IyJEOGHcVvnz4nWSHsuO0qTaqvpmN+Mw7+w9lEtrkp0jGRTHPGRQOydNk5eR119P3k
	 oel8jPWlvT6f+aJyq8gyCGgepwZKIDnw9zVkwgswSheZknFPChS70Yh+mm2kVXLLA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xDiqyJlJ0g36XG2k0TDrJLuURQ8U00ZKaRqd2X9QswY=;
	b=b4FfxS0I8xjRaN7/Sw34PBsrdC/aUK/daiiEPSB61HX15zGnH25+oEg1xIkrfl6ZraId
	 4vYbqdDlLNS38oLQIdoHE1VzJfQ5SI6xeWBZI7Eb/CH1to/eCUQO0YMBcpZ2X77cB6UKX
	 u3Wkvz7JHa6r+nrB/NwZ6CDYU0fnIMewdkF8dIFrSOBzlpLNr5k31K1ur/nMBfBLA5vCg
	 OFs9mKSb1pO2k9o50kNwg6r+hVkMSPNLVs/NbYS44oHE43oTEQMl7eTOs/g/+4FYZ6gDo
	 YjV9ID027nNnVb63y3ILA/W+sXRxZdBgAE4gSATd62L75b/Co/rXmZzzCSFhx9ssc7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X83wUEPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276CF606A31D;
	Wed, 16 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X83wUEPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C640A1F00936;
	Wed, 16 Dec 2026 18:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446650;
	bh=xDiqyJlJ0g36XG2k0TDrJLuURQ8U00ZKaRqd2X9QswY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X83wUEPWUFw1QoG6kIRtoWo9FaXAkB+rm/hA2RBhkSFlgXyeztPDSipkZTBEqXt6N
	 +cYTNhO2jXWydiuPn9CAhR5IR/vYCZmX8wMqZrrGwBOzluNarbhcDEpWchEYiY0xhE
	 TqnMCfiQv5dPU57Q3i3RPFFA4kmtKY7J6vFvI5S1PkC03yDo9iuF0LH5SPoRJIcNV6
	 axWeQeDgRhhWJ5/l9o8j458ClHZrUK6w1K30KfrmF4W+xVFWo2CIE40XIUwgvz4sY5
	 ZOHidm4N46ajkd4d8KkoRoEWQS4Q1CLkJcaOXSHHQwQswNyPHPg7WBdFOKl+WA5mgn
	 Uf7ln1kLJ0Tow==
Date: Wed, 16 Dec 2026 18:44:05 +0000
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
Message-ID: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-2-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="HXdlDyRLI9sOBM2H"
Content-Disposition: inline
In-Reply-To: <20261216135757.2179563-2-weihong.guan@gmail.com>

--HXdlDyRLI9sOBM2H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 01:57:54PM +0000, Weihong Guan wrote:
> GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
> CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
> brand.

Compatibles should be for the company, not the brand.
Company appears to be called "Gedu Information Technology (Shanghai)"
not GEDU Tech.
We typically use the website url for compatibles in these kinds of
situations, so this would become "nanoland,.*"

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 20a3b24319..aacef48553 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1981,6 +1981,8 @@ patternProperties:
>      description: YSH & ATIL
>    "^yones-toptech,.*":
>      description: Yones Toptech Co., Ltd.
> +  "^yourland,.*":
> +    description: GEDU Tech (YourLand)
>    "^youyeetoo,.*":
>      description: Hong Kong Cybodev Tech Limited (youyeetoo)
>    "^ys,.*":
> --=20
> 2.47.3
>=20

--HXdlDyRLI9sOBM2H
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLb9QAKCRB4tDGHoIJi
0pW7AQCmxri8c46OPIRRd7/zvR+UoJalwCLbPntFci3QW1mmlwEA/T0sFXPPpaGE
F1a4onQCLUJlu6paWHhQDeW8eBAukQE=
=mWJi
-----END PGP SIGNATURE-----

--HXdlDyRLI9sOBM2H--
