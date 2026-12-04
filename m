Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416807;
	b=SNI1xU1i57ynItDGmitRnk2B62pOIGCB6DxOE7kXgQxntsmScqWDgdY3D7tSyWG9j71C
	 hUPGjAzcZ6M7OCzwCAfncVXRsyypIXAdhsgICnXXh18R000aZ+i9MMe6TMU56cQXITMOu
	 7woZ0lGwCIkw3g/laKvRzVjyPk9hlS3mpYTTc7Q7y6dpgl2q5u4HsD0Y1uZE0VyNAftxN
	 /GLTf6ziCh3AWTJD4PBWmREwRPk3a7S2JAM9ArUbtpffyy1eQT33dROldoOaJeqUK8iIF
	 P2btnh+dAEMY7CRCN/zduMIH+ee8mR3hp0GwS+OphOZi53/Kt1cbgOOVX3iiG9ajcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UMMkbI3DZNalwDXkgbR/4h/ruvcAvsUZRANnXfuX4qI=;
	b=4nvn60YrLbfnjEZBiVNtT2SZSYEBLnqpdLXia81xMqakByWaOSWA3E98HHCxQFOalfFf
	 21JLYBid42N90OEHiyQmSpBGpunpONDhHt5SA7Jwf3SWX3316cQukZ8BYD7sm8veHEjHd
	 qOawSdosuQrBJcZisuKhAZ+57j5gUDuz/f5FMh50ygOy/sPV8eCqTso/sUSJn4O0/WV4Q
	 uYbwfZYjCDy+SCoKfYSE80PorhXdOfzTHjvBYZd45EH8ZzP3fMzQusDR6Zt4YZlUnoNcw
	 S3Ucj9umZELBdi+GeZ26nJnxSrAIXtOgZGjt3lsfTxUs3cFHuhSAEgXq8yVmLdJrayA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0kmlzsT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE93C606A322;
	Fri,  4 Dec 2026 20:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0kmlzsT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F551F00936;
	Fri,  4 Dec 2026 20:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416807;
	bh=UMMkbI3DZNalwDXkgbR/4h/ruvcAvsUZRANnXfuX4qI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j0kmlzsTCCyfX4jNHvVm/j6/hQebQDgdLCT1yh1OoiTwTdJmM98UMB7KXh3x9Cnmq
	 djjotOsV7V0A7rAeGKUZ9EUBE6coWHJL4L36g3SmE0UoPT78UNnKEi5J33z1gA5rgK
	 3B7kwX0+e+PlWL65If/X4nLFqOrsiOzNLNEdLDhhidDb0uVsCNKyCrVwh3900fYqkS
	 f6IYs/uRKUx5zsS6afFjWFSwFlj9T/bZ8H640+EvsTTPGtztzRbsHk/tA8MwXLNwqO
	 w97uzCDn4qpgA5RCMQaeAVLUbGUDCrH51n5xIXFCi70CXMmuxRTvInFOx4hYfwEkVI
	 0oQ249TyKFCng==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C313808236;
	Fri,  4 Dec 2026 20:40:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3] Bluetooth: hci_qca: Wait for baudrate change event on
 WCN6750/6855/7850
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179641680615.1879734.4368723458009162837.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 20:40:06 +0000
References: <20261203024327.2187822-1-shuai.zhang@oss.qualcomm.com>
In-Reply-To: <20261203024327.2187822-1-shuai.zhang@oss.qualcomm.com>
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Cc: brgl@kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
 quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
 jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
 cheng.jiang@oss.qualcomm.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 10:43:27 +0800 you wrote:
> From: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
> 
> The baudrate change command (0xfc48) is written straight to the UART, so
> the HCI core does not track it. WCN6750, WCN6855 and WCN7850
> answer it with a Command Complete event. The event arrives while the
> first firmware download command is pending and ends up as:
> 
> [...]

Here is the summary with links:
  - [v3] Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850
    https://git.kernel.org/bluetooth/bluetooth-next/c/2892a50b803a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


