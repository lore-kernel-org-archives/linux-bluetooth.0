Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880960;
	b=TRYUfLKbTBdPp3D/mS74hCQ94k10tOewDplnrmj/PkuizyJkNtTMI4nA7wF5PHFoz7PR
	 Gkn4Hv7NI3ZqfI40HQg9skErl/G5NPNz+tdcCSsVSZIwv4mPfq5Y+3kHkPQij1MnpjqM7
	 0d0atr640BUhVEYFflCxV81f9iOo5N2m93sgalayzeZVI33HW9E499Ip09P234d+Tu9vc
	 nm0VXdUMyhFyfLGrfk4fR+59DLBSD+1flJT69SZSI+qNji5TZUuERwWUQhRRfl3VtlxO6
	 elH+MxznbDGs3jn9YDPPfUWTtR0jp8W4t0R/BDqgd15Je9cVWf/wo8d+XSpb/TPBPsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+nsgxakc/0SiLfrW+HMb7N/n0lxz4+a2YQxZbWnbta8=;
	b=rRMOSR8WMrea6bYC+huaxJP/lRTkLZfz+SDhbs9Tm7cqfbX8CyjzZGFseuv5a1aV8wVB
	 JLaTohX83wbBO2Ud8k6FDPl1m70C/zBObQOjDgVQQCYxmN6AAo+Sls2pbzQnL+BPcU1rD
	 YbL4MfDXM4n8liS+F+cnAvBqmTg6LKI9dcTA3pWO0xkdsqWQ1+Kklrpw6msNBiuRd3Nd4
	 h3jtSXmsP32QSFPZriXLHl/MIFjOig7M3Ft+01evk+9Hn/mEWj3QcWHclIma5JbJ2a2eX
	 rtnPGwbtGzQ5X4QWqROJf2fDy0L1Wv2vuU7mx2acpzwPHJ+I3prVhv2FgTmVzlQBs7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZlcOUd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0524E606A31F;
	Sat,  2 Jan 2027 09:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZlcOUd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBB21F000CA;
	Sat,  2 Jan 2027 09:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880959;
	bh=+nsgxakc/0SiLfrW+HMb7N/n0lxz4+a2YQxZbWnbta8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gZlcOUd2s3peLKMdOwfPDgz95WNtTKIua5FofIpTtm6ftZDcLVVdwFljP+cDVt1wt
	 mgO9TbkaZj8a9okR6OIh7D0L5JVa3AueOJwPeknR/fvrCLaqL7qbt6dhxKCvC3oStN
	 csR7cAxWS4Ai3aYCnLal9s32oqll0xjCjAtIzEl9ZmPv8+o391aZupn9J7/WeNQHRX
	 HlGsbGZoFBxs5K9V70mSp5ncuLtlCCbi7eNPS4q/Gsp8xigg2aPtmYjbfBwX0zNv+1
	 v9gdW3NZiPeNJBfr2UFs9Lh+JL5SxtmKdOiQGvjOlh6yNEfkfZ5VN4cc0wYYTR55gN
	 I6CuoUxtwsqwg==
Date: Sat, 2 Jan 2027 10:09:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, 
	Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
Message-ID: <20270102-industrious-amphibian-jaguar-af21b7@quoll>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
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
In-Reply-To: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 11:16:20PM +0800, Junlin Zhang wrote:
> Add device tree binding documentation for the Qualcomm QCA6595
> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> controller in M.2 Key-E form factor. When the PCIe device
> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver

How 0x17CB:0x1102 is relevant here? What's that?

> automatically creates a serdev child node; no regulator supplies
> or enable GPIOs are needed in the Device Tree.

Not entirely true and you received feedback on this already. Devices
need power. They do have other pins (like reset or enable) as well.

Unless, you add it for a fully discoverable PCI device with no
representation in DTS. Post DTS to disprove it. Otherwise why do we add
discoverable devices to the bindings?

Best regards,
Krzysztof

