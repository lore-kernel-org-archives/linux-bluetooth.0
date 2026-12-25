Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187115;
	b=hRjBB0G/zc4SVrgqGUWyn/OcpraaE9c7CKzhypYsVfmYByz0yM9ChcKcfvs8y48tUy3Z
	 oH0hCyNzIr9Rn+lsSFrlvWSCbAOa3g3LOyFVWolwGUyt8sXqKILWoSXUs1Tp2HCmQ9wHh
	 24ggtLDgEuQV8bvTehsoDJ7NhiuH9PxxEbpzcAAT5d5WnGl9zEfs5m3xD3yZ8twr4hhA7
	 xmjJEu7Vq67iHojxXTsvFGjVhTAXMmrybWmBbufVQY/yOTLd24wB27dtvC3GFU3Srl729
	 2tk6aTzJ7gYzrfXLL2dqXE4hark19K61zXeTtfe3bUtSPPWXBlV+THCax0z3h1zllpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yzrfAfZOluIOUponT4tIf5mg+2Uy+6A+vgO1aE1u5aA=;
	b=SsDcUsYO1GM7RXY4OGfV3txDBdPZyBQcZdh5w+uapIS7vg4vcBN12nbCxGFFgSYrJ7wI
	 iihDAwOV7EC8mJOm6No2MgH5g8bKlgbbsUc+a6ZusOHclF/XFNXtZ3hklYQc6rAnwa06M
	 F9jgSFddxiodLYSlRNrYzStXNkwcjxRbPiPA99Z4OEV4GkoDZwBgRsHyVm1/LV9n5Dx5z
	 ki3ppNWI+NXI+8rYf3b104TyV8uq6uoXpr+ncHhZypNfgAfIaK0+dPGjfu/J09MN/5Jk8
	 RsY/DUTeKgGeuh9CxyV7Rd8LMVj+9x0vK4szc6dvGPDZqFwOe/9cTOaUta1U1whB++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbzCqD6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC410606A31A;
	Fri, 25 Dec 2026 08:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbzCqD6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBEDA1F000D9;
	Fri, 25 Dec 2026 08:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187115;
	bh=yzrfAfZOluIOUponT4tIf5mg+2Uy+6A+vgO1aE1u5aA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nbzCqD6Blwu9OTlm97oLnXcJRa7wlxUxtV4xv+PaQ1cNqeVmg5ROhMR9QEMQN8uWg
	 Hq3rKZXvjrNXXt6/0FK3CU+oB3FPyxGJtnlzbz7M5sVns5fniaefqzTfDJWhGjCj36
	 ljz5sz2h/CEaMExjHFc7QYkhF1Wav17OdMn/9BKf7eQZxPkEo/XZk30ew3nhFZ3yii
	 x3MLZpILwjcEwkQCt0FL/d/CgSOgAdsxGBvHvwuGdDpxPLvEGqpiEQ6xQI67Sanv9B
	 tSUrirFJTOr8hDVr5Vagb7Cf1gye98kzSH+aFwjT917yFeFlS6piKWh7fgPyG9kph8
	 sJc72kwF9yWxw==
Date: Fri, 25 Dec 2026 09:25:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, 
	Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
Message-ID: <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com>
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
In-Reply-To: <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 10:09:40AM +0800, Junlin Zhang wrote:
> Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
> QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
> factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.
> 
> The firmware uses the "gn" prefix: gnbtfw for the patch binary and
> gnnv for the NVM configuration. The chip advertises wideband speech
> and valid LE states capabilities.
> 
> Also fix a whitespace error in qca_power_off().
> 
> Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Same comments as v4, v3 and maybe more...

Best regards,
Krzysztof

