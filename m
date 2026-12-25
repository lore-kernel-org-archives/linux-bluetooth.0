Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186948;
	b=tVhMRsgzSZv3yC+FQXjnCY9SJB6OZdA4Cgeo/NTFWsfzjUttBL9s/SjhEX2/1NSM+iKR
	 9DpXIZt79461pM4Isx06gj5fuLFIFrbFLsMjyTbKmQ+7l5RS/ZMaXqGSlNAMjvvbsSGX8
	 UF8n8LcxWbyovyrn0Lc6ZAa7bojru0/IHumT9KG/hrzCj7TW/5WlliQC2rcwjVZzXzLbF
	 QtNDwKoqVJ1zdZ1PYInJkkxylww47pZYHKSQhyhRy+iOyg+WzwsCIOhobVKB9mgyquMiE
	 S8JCWqPcCxia4psbogWR0PwpPjbKhBUMHyXknSbvxM/HXval8upT2207H+ZMmjXiexg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l//XqYCcoFK85sZyLfo177kNTP2OkIxshI+sRsZHFN0=;
	b=vdpPBkH4a+sVJFW8UuJzDqpPTD0Na/4Wfbniu7haVHOA4AXyo4BU5IzcZQXauZYLswu1
	 apzsoP80XX10Aox8H/F9H73bmGNEaSIEZOoZ9u5Ywjzoc70Yd6R4ghngUZiFRBaRHv+Dp
	 eveVXt7/oZyje/5dOvWLHAmapNfhVXUD5CorxSbybrffoI9KKVdmle7dAqnSGIaWMQN8B
	 cSq48TsJzY0egpLDg3nAZpLGRELTs51/U2EOWIOMm0BuNkTprvySsXkmXZsACB4EiiDsN
	 aja3MEb5/wJBeMmAKHrkZDbYVONWq6vtSjm6YCeS0mmPPC88bu7JuIRSpySbE9RgjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idq4Mlfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52CA606A31A;
	Fri, 25 Dec 2026 08:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idq4Mlfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C8D1F000D9;
	Fri, 25 Dec 2026 08:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186948;
	bh=l//XqYCcoFK85sZyLfo177kNTP2OkIxshI+sRsZHFN0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=idq4Mlfon5/EURt6dK14wmQwIPMmZZSV8HpKxI+0phsqqfNlSiOh71Tl9uztZGbrN
	 76WGHYdlmnuIreoPSvz9Z6mC8qcgM980ejoSgYW4GsYPy9345Ro29Q/43EDkZw0/AV
	 rBd2OspTEfby6kQe4OqxlmpuEvtXIAGOpu0ew2uWujORSshiyvih7uuGUGX36jotcl
	 TBGNbiiL0TX2VFNz63BUwDF5H8Qu7MlfF1VZ7YGwyO7l97y0GLShrP3sMQqmZypmj2
	 ygACZVVAT4wrL+En2wdviyR7aEZDG+8NbiUQQoVIZPmQny4uSdhk4cSpihRvFPHZGo
	 5mHpZCZs1jSow==
Date: Fri, 25 Dec 2026 09:22:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, 
	Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
Message-ID: <20261225-sweet-therapeutic-dove-2edac7@quoll>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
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
In-Reply-To: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 10:09:39AM +0800, Junlin Zhang wrote:
> Add device tree binding documentation for the Qualcomm QCA6595
> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> controller in M.2 Key-E form factor. When the PCIe device
> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
> automatically creates a serdev child node; no regulator supplies
> or enable GPIOs are needed in the Device Tree.

Why? Device takes power from thin air?

> 
> Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
> 
> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> new file mode 100644
> index 000000000000..67b0f247a7ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,40 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm QCA6595 Bluetooth
> +
> +maintainers:
> +  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
> +  - Rocky Liao <quic_rjliao@quicinc.com>
> +
> +description:
> +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,qca6595-bt
> +
> +required:
> +  - compatible
> +
> +allOf:
> +  - $ref: bluetooth-controller.yaml#
> +  - $ref: qcom,bluetooth-common.yaml
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    serial {
> +        bluetooth {
> +            compatible = "qcom,qca6595-bt";
> +            max-speed = <3000000>;
> +        };
> +    };
> ---
>  .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> new file mode 100644
> index 000000000000..67b0f247a7ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,40 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2

I don't understand this diff.

> +---
> +$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm QCA6595 Bluetooth
> +
> +maintainers:
> +  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
> +  - Rocky Liao <quic_rjliao@quicinc.com>

Best regards,
Krzysztof

