Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467853;
	b=w46CHTDSSTcLzAnhVmp94mvoUlhQPpiyKxhj5M6+s+CDwYBv5KNQFoxngvRD2bh/4UeK
	 kLVw/wq7z/l6ZUV2yF/9Fl16NwaftEosHeNtRO6An2d2ss9r90Cqug0/OzBoVzoRox7KU
	 EpN0Z5UJpKFR78AoantyyW4AB92CLDMvo2qZxKpFLboX6Qlq8IIUn+SUdypDkZaedqU1j
	 uoprJiklmF6yLSv9Y/GiKdrrTJ9l9DwlSaXwaxe8vFDLU649/gaemGtRrm7BzXV6W/CiN
	 QpHdjSwg4vVLstDCPETNmGZd1Wl6r8Mk670KsIm6zVIreHMDmLMfjZkMFGfD2wnRsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467853;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=otYRWOOWj/KARRYnJMlwzzOmpC3Et9Bc9WSJBoU0KjE=;
	b=4tJ8rYebejfsxkR5pHlnvJY5ARjKgzo1X5HnWG7UTj71dTWTgY58AfTfH0Dun9cVag7H
	 utBTHZSgD5Z8MWrAw43lxpSozjrMq2v/jws4Pib+V0mK0pdYkzZS1GqVfDr1uqmArqywf
	 6YSmv3mq5WUvSYMTMjV5K2OwBxu7NR8eTF5hWZNhz9xW5rgARzDj36ilWXJPMepirXCwE
	 SB1ERhd33hfAHzrGqRVLNIuTVRNmsbpP20XSm5/siNjm6cKQMk/NfQfeM9BK32YcbBJZz
	 1Owctlonl6VnT6wFG+EXquNbLlKp1DvSa2MyABkKssPprBnhwmUajwSjoJwg26Oh44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tpr38sEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CC6606A31F;
	Mon, 28 Dec 2026 14:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tpr38sEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B191F000DA;
	Mon, 28 Dec 2026 14:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467853;
	bh=otYRWOOWj/KARRYnJMlwzzOmpC3Et9Bc9WSJBoU0KjE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Tpr38sEXRRD3p6hGPeJytWd/c2fmgsakGK0y3ONrIrlVBZIWPdvYIAmBf4oROrvtu
	 tyQLeQp5UYp0BPBftNRdlEo9mSQBboCX8tAcuvi7tH5n+hXaJ2cfxFY6kFwznL6CCB
	 k2cYT1PYf7WVF8QtuTcwZ2R+3/CEixK0OniuxU2ugOHv/0GSSdRgyUIfX0uJ1pytc4
	 AK6R46Vj9y0WJsv1lVbiHnW9KjCE8qO6jbM5AV9AKaZy5bJgF8+HdcG3+333bMC22g
	 drZBROU/bxwXWJbe8XMjDSbbBoka22sP8MnVHeN065OgN0bHg67H2nz/CefB2R241F
	 ZtFe2zYuWZRLw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 907DE4279558;
	Mon, 28 Dec 2026 14:24:06 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Balakrishna Godavarthi <quic_bgodavar@quicinc.com>, 
 Rocky Liao <quic_rjliao@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 Demeter Barna <me@fromdisposition.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: enable WiFi/BT on
 SM8350 HDK
Message-Id: <179839998470.962067.16872812121410265269.b4-ty@b4>
Date: Sun, 27 Dec 2026 19:33:04 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6xupK+cRwsGb9REbIf/E68sLBhXUURQ05/N4Qx++59A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNChlPe6491HfwodHJjWf+sns4flWbcc/Ob9pyF1cl1
 4Q9wsUSHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI3SMM/3029rmWpfdzNuVk
 Wnj8fdw4U1+ER9jqV8Q01xVJPxsO/WL4H3tpRbvhxpCQntRn+zqkdobfUlvLwsw4oXpW5AN1l90
 yPAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 27 Dec 2026 20:54:01 +0200, Dmitry Baryshkov wrote:
> arm64: dts: qcom: enable WiFi/BT on SM8350 HDK
> 
> The SM8350 HDK has an onboard WCN6851 WiFi/BT chip, which for a long
> time was not supported. Bring up different pieces required to enable
> this chip.
> 
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[2/5] regulator: dt-bindings: qcom,qca6390-pmu: document WCN6851
      https://git.kernel.org/broonie/regulator/c/d217e25ae93b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

