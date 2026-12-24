Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111252;
	b=eu/fakQ9hUAjECWgOQ1/KR/BJ8vyD2p5oZDsh/ssSRSLhAvHCqHHrkn3MpMmU7vz6Ysy
	 P9YIG5X0FHz+AGymYdj04MyDk2M/47Ck22jEcB2ul6Vw9P1zFCD394MNfzV1eNaHGt4n3
	 jU2KIeFYECJYBRP7Y73QK//GeNx56gc9qqCpc/2CPtaE0JxKkMA0Gj8z8bRQyMNtGkdlm
	 aH1nYSVmHBwogvxiNRXRtNFJpE72eqMJHxDK9rIH3hhgEfh2AhDCn9caAnPRCdF0V5hd8
	 FjpCqRPEA6OPJmpinNnV1V9sd7XcbVpiHbrs5BAIc9FExxdWibbarJ1kFhMsfQX1jhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111252;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=fsZCP2JYLGsZaZySHOqCazcnsLMEv4ksm1/79dmEHFk=;
	b=qDnCJ8XxW+Qb4a6G/i9H7w7foI976LKfTLfQ+uYjUmSPWPHTnNv2c8/OWsj2UWWPsPYI
	 82+l0/mQnPRZHL2rq+pYnEe6CkpQrUvYEdmZ2Htkc07xmsySWtxov6PQgKz3GTovTI1b8
	 2Kai/1GGxhbv6j8ZW0/HV29xOAY+kvxLc7vBAB23vKjLyA5ymQbMFwaZxamWBkr3ZcAHZ
	 Y8FZEP/R53LSDW2VcHYsWnM/3Xv8gIxdn1k7xk7z7sLV/qRqH/z9iPYFXpfqQY6FkZ6bb
	 ZJ7hrM1AX9rmPrq2wjxnmzsFLfxY6DD1hgydMBcssmGsnJ3ss9gKrJn1s3vNRbb8YJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=ZFs2eqoA;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994A6606A324
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 11:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994A6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=ZFs2eqoA
DKIM2-Signature:  i=1; m=1; t=1798111249;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:GqWyeoeK28rnNUhZS41BQl41yeGe
   uF3x2c1wFK4L/QjQFdZhaKpxGB2S7b5sOvagzMedSUTGglDykA49b42ne5YELUz21qQld1Z97Xk
   KhpqQoegnKeIIQuq4i8LpK24MWW1VpvrgV7PXDs0k+86f14FXvBpyPpga4wI8i6ekcoP4gD3JGm
   OMm/In3jvKKiXzWVQTADYfdwdqStJij47sLgIPxgHFUnXybJM4a2sEuzoZf9J7dmFsGKvAirqV3
   LxL08K/beCTHAtaxZM830o4qarnSJe4ySeDIOiujOmE2IfzDOilYT0aGehbnuVD+rZwIhpxu4OA
   31m+nATcls98YQ==;
Message-Instance:  m=1;
 h=sha256:
   l6es2u7OBN9ZcyrVnT0aB6qjYaajx9mKSqPpg0iI1EQ=:
   4/VbjGbdelBIfn3cc3Eu2Q9sWD7gCTKnpCQAGjbzjwY=,
  sha512:
   z75Wh1qJgPmGjg8XEY2W+hBbivyO7boiH5/h9mj6ixPcCgdgGJYnz7QrW+5qW7ZCiuC4CC7If5Imx9Voz3LSnw==:
   85iV+ry5Qn59jEnIPqft/PfBchhO22+qdsQDRwI92Ap0yA1nWOkel5on6DbrrMtItV/EWLfxJpRk1F+cWKPzJQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798111228; x=1798716028; i=wahrenst@gmx.net;
	bh=fsZCP2JYLGsZaZySHOqCazcnsLMEv4ksm1/79dmEHFk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ZFs2eqoAjX18eq3kXUxcRS6jZiDiwg9of5/cRh6dUtj0h4sgQuZaK0RMKaDgglUH
	 5wOY3PoPpusqEWff3SJVGe1mFwqa49rMg008ojxMWlt9L3AqX3hoktde+EiC+OEug
	 OvN9sOqQV+bxOkpGp8rZbm3GHPhl2u5Hkfl2FmieBwz2iU0DtoZS16yh0RRmSr2La
	 JdFIofds17g2Qob96imvDYyGMHJBV/iLuQ6TGnB/I2JCoNXvOXEPvlYrOoe7uRqZG
	 2bXGpWp1UbbwOmVaSNj4a/4+tc1lNVA6j4ekc6B0GooELg9ZfSWk27vk+lCXdD2Ui
	 3hEJw14gvJsyhU5MmQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MjS5A-1y5FuD3Jta-00buf8; Thu, 24
 Dec 2026 12:20:27 +0100
Message-ID: <e82de86d-8b71-4ac4-ae7a-aebc0b9a6739@gmx.net>
Date: Thu, 24 Dec 2026 12:20:26 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make
 Bluetooth address unique
To: wmartindale@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, "Ivan T. Ivanov" <iivanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Stanimir Varbanov <svarbanov@suse.de>, Peter Robinson
 <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 linux-kernel@vger.kernel.org, Luciano Nery <luciano@lucianonery.dev>,
 Simon Mikuda <simon.mikuda@streamunlimited.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
 <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uIaj2KekGbiISQSCvl6fsbgyNuE0kTjGkveVhCOxj7FQnqqGtCC
 hCe8lW95dll1kFVgf06EPMzAHyn3ldhrM0qvDBXTAMdH7LpGXYw7NXpUFuMXudmVdrzWS4G
 Y4wOP91rn2Wi/Zl9Wdz2dgbZI1Ie341iSJtiiAZYsC2+nVTI48Ey++jN/tgidVwW1mIMfsD
 d3kTjJ8jFdO2h9NRSRvuQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:oUpfvu6GY2I=;HyBuBOect6yt9Y71pqdMvKVR+6L
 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
 /nV2XTuufkL0zIziLs1UIFBEO4Dw==

Am 24.12.26 um 00:49 schrieb Will Martindale via B4 Relay:
> From: Will Martindale <wmartindale@gmail.com>
>
> Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
> BCM4345C0") the kernel no longer uses the controller's default address,
> which is the same on every board, and without an address from the
> device tree BlueZ lists no controller on the Raspberry Pi 5.
>
> The bootloader passes the board's own address in local-bd-address, but
> only fills in a property that is already there, in the node that the
> unnumbered bluetooth alias points to (it does not follow bluetooth0).
> The property was in the first posting of this node [1] and was dropped
> in review.
>
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.d=
e/ [1]
> Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C=
0")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---
>   arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/ar=
ch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index 6c5bd1016..aab52d53d 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -11,6 +11,7 @@ / {
>   	model =3D "Raspberry Pi 5";
>  =20
>   	aliases {
> +		bluetooth =3D &bluetooth;
>   		serial10 =3D &uart10;
>   		wifi0 =3D &wifi;
>   	};
> @@ -240,6 +241,8 @@ &uarta {
>  =20
>   	bluetooth: bluetooth {
>   		compatible =3D "brcm,bcm43438-bt";
> +		/* BD address will be overwritten by the bootloader */
> +		local-bd-address =3D [00 00 00 00 00 00];
>   		max-speed =3D <3000000>;
>   		shutdown-gpios =3D <&gio 29 GPIO_ACTIVE_HIGH>;
>   	};
>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
