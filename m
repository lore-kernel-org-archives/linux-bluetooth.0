Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702404;
	b=b/9UPb6ttcxrJEEjVO6TPmwPuZd7lIuSKxIudjs8rYn0tqj13rQRuu+dcOJSI8j+8N3J
	 /jrE3jeoUwBmJrfI1GFKWF4zpGW5i6ZqxH5MjVKTy1ZSkY4nqTqdyIW2rxNlbe2nnZWE7
	 eBGfAAl4dg6FQMKSeHl4yRiS9tGBt50tMV4IDRo4buDLMNASHQ8HRnOM9WkUgvOHxzbUO
	 jA/oDJr90gRIYyo762GAb6asFEk4Az1Hs2WUYkwp0WuEpR77vILADGZy8xF5KB4nE8Ox5
	 Q77CytPYvBXklZJKjJtjArC2F4T39LUR1KolTiyGJ7I/8mrsz2UCDJJSbYSZAGPCDow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ezSjy4a/FWvfy3WMILSDpE/FvHtZw6l0lHuqRQMJ3Os=;
	b=Tu5ZSDQFYKK8d6oimegkMQBp1TRXLOF4EOLiUxkSn/CuuytfkPlZRMn/naf5x5AL2yDD
	 fZmjEKvQTiExRnTEZEL8d70tsELm9LoYJ4Ar5qv2DzHBoWmuCo+auVYhbNNkMNaiJy7FL
	 25TYoghR74/8tmJt0rDZs//AP+3LSP6JCKWTUGeT4iYi4nNHmbtreHoziWltmGNW8Kdar
	 lUrSKlnf6wUEIRcJZGh8hpb8jVurgokmkEgqpg3gzh59Nxu8fln/RwSKKarUF5Omm6YOQ
	 VzVI8VMQYFlGDIl2/HKEZVzxUmrWS4HQbM2IU9XcG5VuX9H0HzxwwJZRsqeVNdtWyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWlxL9wy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78064606A31F;
	Thu, 31 Dec 2026 07:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWlxL9wy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3D81F000DA;
	Thu, 31 Dec 2026 07:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702404;
	bh=ezSjy4a/FWvfy3WMILSDpE/FvHtZw6l0lHuqRQMJ3Os=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DWlxL9wyGIFI1ER52M6R+A30PDRGFrymBZ29lemg3/T8o1XXe/h4zjx9+PuPf0GZL
	 6Tk8+ahQIxYxnMPzkKeAuYG1os1qix8151p2LqRCLuAcCfQld7QawgzbPY822RVZ3N
	 ZRG80TZFJ12RR5YwQEwXobz6xNovKCUpFDWrgEAZ7tu+4usc/ffNJKlq7v0sPagTga
	 j4mEaHvWdMg02RVaai6gEFiqz6seqhSrc9IGtr4hex/J9EGq1dJxWHgngrPKNKNB4M
	 NXOtRapeox9xoWV7vqekgWtMVI5BRyKSdY6iisj7rizVC1XYExltEghNc9q37R7wQT
	 yE9Ix2Bnvrs4g==
Date: Thu, 31 Dec 2026 08:33:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ye He <ye.he@amlogic.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: net: bluetooth: Add Amlogic w165s1-bt
 binding
Message-ID: <20261231-neon-upbeat-bandicoot-a1dd4e@quoll>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
 <20261230-bt-aml-w165s1-full-v1-4-1d9da20034c4@amlogic.com>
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
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-4-1d9da20034c4@amlogic.com>

On Wed, Dec 30, 2026 at 05:43:56PM +0800, Ye He wrote:
> Add the Bluetooth device binding for the Amlogic w165s1-bt
> wireless chip under the Amlogic Bluetooth bindings.
> 
> Signed-off-by: Ye He <ye.he@amlogic.com>
> ---

A nit, subject: drop second/last, redundant "bindings". The
"dt-bindings" prefix is already stating that these are bindings.
See also:
https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23

>  Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
> index 6fd7557039d22eb3dbd2efd3b5ca5c59aef55d32..39f5f09adc2061f24a22d51e7a45b490d38a5445 100644
> --- a/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
> +++ b/Documentation/devicetree/bindings/net/bluetooth/amlogic,w155s2-bt.yaml
> @@ -26,6 +26,7 @@ properties:
>        - enum:
>            - amlogic,w155s2-bt
>            - amlogic,w265s2-bt
> +          - amlogic,w165s1-bt

Why random order?

>  
>    clocks:

Best regards,
Krzysztof

