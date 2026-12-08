Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768412;
	b=PZ1Rs0r1iMg8LEpevhzZS0Sf91GXlj9Fhlpl31/riVR2tvHy8h/zvrNtSZLPzEIxJ+67
	 jfr7WM9GZldXlgNou/3RINrLaH3am7AkvjYE6NRM87jLoHiQfURQGXjsT3rcTVPTfB4bw
	 Mr5uiMqW89gwUt61i7PT4qngryUyTZAArptX+H+AOZxvtr3WWZkB4fsoaELY2dtc6Mger
	 Zyfokn9UAg+R0XkHtxdK3MlmNqjwvbk3ya7nRUaTp91BHtCaURRLjhUSlO+lVQUJ9VElc
	 0usfFB5mQ6pjMNEjT5YjkSD7W0V2KaCkrSZXvfdSch294D236JQS8/KMFRY0zKP3xPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=p68S0aaA1plsNnHMhvFXAj8oO8ir2lIe99AWXfm3kHo=;
	b=r78Rtj8FfgXzLfJIRXKOf3hhXMITL1r0Yu8mWl1QKpMjk7NffpKQWkFfrLya1PwuxWrI
	 qlENsh5iMR8dJt2VJVFcLIZrszzSz2qb62O9PImj904oQr6vnf2IpFVWXV7wo1yO4AR/g
	 LO7Do9i/x7AxXLIBR+0HUAcRfQy9eMuR7vZ3a8HypQapmMBiA6/GbEPx1q8RKrwb77D97
	 xj5I0TvXWIMnaUpf0HUpQW2dM3i53rRANRiiEs90EGFs9JBQE9tO1h23JgYci4L7vOAAU
	 C/rNTJ7nCspEr/st0S2uJg+WROVTTsAFDBUNhnVtM13uL7HA6DNjDqZn8v0SAeE1u8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSpQxbSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF68606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 22:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSpQxbSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA7D1F0092B;
	Tue,  8 Dec 2026 22:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768411;
	bh=p68S0aaA1plsNnHMhvFXAj8oO8ir2lIe99AWXfm3kHo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HSpQxbSNGyJNfarOI3SheTHOJRFSnvW5Gk6i+8EB22mjdVhgfVCk84Ngb48CHP6zJ
	 c14g18gkGEHYm8tK26T1TcVeU7P3GbVwJ4AOlv/buLzN0gfzU5l2MIGE33pO8VUBYW
	 x7OjP4MjXaCW3Y6juNETLDMzw92xguiQeyrJp7mauhn9kZSPtq2NYHEeqpuP5w7Owj
	 WPALG2FaccWxJwq0004kmmyZrrIsNu1LqctW1LfhXRMtMiRPSI7n0eZSIWCVVDXP4f
	 3j9ZTx+Hbi/EQ95gKWN0XXWPnrIWw3evKRRRftBLYA0rKovnoDI1JGoB9mcXy8DaDB
	 9Xcw3p6GgepIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B963808236;
	Tue,  8 Dec 2026 22:20:11 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1 1/5] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179676841041.1486307.3573691351343929213.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 22:20:10 +0000
References: <20261207195417.2245741-1-luiz.dentz@gmail.com>
In-Reply-To: <20261207195417.2245741-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 14:54:13 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Enable the Intel PCIe driver so the kernel CI build tests, including
> CheckKernelLLVM with context analysis, cover drivers/bluetooth/btintel_pcie.c.
> ---
>  doc/ci.config | 2 ++
>  1 file changed, 2 insertions(+)

Here is the summary with links:
  - [BlueZ,v1,1/5] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
    (no matching commit)
  - [BlueZ,v1,2/5] device: Add btd_device_get_conn_params
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ede096782431
  - [BlueZ,v1,3/5] asha: Use btd_device_get_conn_params for connection interval
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7eddaac985b3
  - [BlueZ,v1,4/5] unit: Remove test-asha-conn
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4c7132870da3
  - [BlueZ,v1,5/5] unit: Rename test-asha-interval to test-asha
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8ac90df0cd92

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


