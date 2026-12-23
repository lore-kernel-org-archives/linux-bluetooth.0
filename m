Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028103;
	b=EOug1zqQFt8JRGeVn1Gd9oapXo1ziTvb8RzmKFWVQUC7R8ikCmghzoakiQ0Jqis3PQuF
	 F4dTXnvs0YG8iUhCQT3/qbv+GSEHhDSe5xWGsfBrAU6IUw7VyM45VxLBk9uGIqFK/vmoh
	 +ssLHEPQ76sOwWB+WxeLa3dz11KwKuYHNV1uHLCyPIOk09bFnC1DF3r1yxo0hfUdvdFwu
	 dw0wjr9sqUQozNihGbC86CwtF3gbRezoFVvephBfKJ5YJf50MBPA6/XkMH2/G5Rw0KSWM
	 DWcQVGjDIuMitBi+rzTImqEjKiSJkYLPVaOBVGrih4nVGCBQ0xiZA+j28447SvIqFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bf0+rp717UH/duCS8ofW1ewehT3+2mcIVI1jdL7Vjio=;
	b=1h7JalMkKQLnpyZMLqogz2wAkOatwxmqFviUFTx5Rh6x9tkMtmQJQqeRk/UNa5NXo8Ow
	 J+YgpON1LwLAFhYEi7KYZLQXnMn8lEDXIMODFgUiqSY6jhiugLiSfeQhpLdQEbLprjsmA
	 rl82vXLLjYQ68Twhj3nXNaX6IwMggqyvl22aUm1QF558WJGAjr/98BVH8SWHm1OlQm85D
	 FbZCbO5Ny0bJApqpDPJ4ICx52A00LvOgieUcKHKRrFX9htvLw/DxaiXzIUol6fK5OD5gk
	 EmZHkpKzcWEnEhtUQWW/MlZMeQiUtRESh1o2UyL7lEdFGg2IugsOEWmKpzRcco6+ojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vj/3YgU0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDAF606A68E;
	Wed, 23 Dec 2026 12:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj/3YgU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8318A1F000DE;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=bf0+rp717UH/duCS8ofW1ewehT3+2mcIVI1jdL7Vjio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vj/3YgU0ck1/aHs/Q2iK+fZiXzRj8Wk13hu3gCOCn1tgUpq4e907QmU4ZtW/YareY
	 NK7ltitF8QySnWx/h5nlOlouOBS7nTgEOTHDikd5PixMzra5aoQSIUIwcEP1wxB9kk
	 J8ltoM9UP4zY9JTnUJes3gDFAFDnIR9duzMTeV2riHAILPTtiCCc6y6lp0zVYEGSzB
	 OI6uNB3BCxLHJhlPYignjn1KtTvSsOk4T0tw5ynxps3A1+nOEo/DkJimwec3b7nt64
	 NoyLRV6tAx3ySDADJTyVT4wiPKjSQkWA9zMgq7i8aMgscAVt1tolBHQJ76Cc+Pswtx
	 ive1J3UVSqQ1g==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Max Chou <max.chou@realtek.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Vasily Khoruzhick <anarsoul@gmail.com>, 
	Rob Herring <robh@kernel.org>, linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Alistair Francis <alistair@alistair23.me>, Hilda Wu <hildawu@realtek.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: net: bluetooth: realtek: Add RTL8822ES
Message-ID: <20261223-gregarious-chirpy-bird-a0b1fa@quoll>
References: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
 <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>


On Tue, 22 Dec 2026 09:29:43 +0000, Mayank Raut wrote:
> The RTL8822ES has an SDIO Wi-Fi function and a Bluetooth function on a
> UART, like the RTL8822CS. Its Bluetooth part uses the same H5 transport
> and setup sequence, and the driver identifies the chip variant at run
> time. Document it with realtek,rtl8822cs-bt as the fallback, as for the
> RTL8852BS.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../devicetree/bindings/net/bluetooth/realtek,bluetooth.yaml     | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




