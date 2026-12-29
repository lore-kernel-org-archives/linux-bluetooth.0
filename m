Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572015;
	b=zwHBqGvWcpP8sLx/L0VinaHOracIrORGMVBVHwQYAXkrQup1hXbO+kilz7UQbjgzMijE
	 Rgu4FZWZaXcTdlgYceupOzp4bKdglMEh/KbzkKP8RQsf2TbuZTmqFg8LiHPX7ROF0lvL7
	 MfHJlPN6/1ofhRbLGc+PCOLaiPLxAjskXO3opMxElYc66ZV4NOjq7u2sXpRGl0Qw7Hoqj
	 shLHLTugXVfygx5+XFCflWNAms3toGHEiahHA7NvMgNUOiox23hCdCsq4eUOA6RKsxvO4
	 8Ps9fEjjllt4lOg3pCnozGohKsozsPfssxYmITDblWFlq5ThfltUk0Pc5oc+DkmGRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Hgo1egO29sJyoeLM0BE1iBBL/Cdt264IDrA0LmvBmI4=;
	b=SxHT4XOglsGwbVSbviMzVw5HkqyxG7KdgCMfr2hJuzJAYz+DMjpx8/ja3WqoqJQqSdwq
	 Mee3yrrxSl3wsavbQhHAqvgL/I9apDIlhY1O3qduQS+x4eM7G5HXSx7/iUH3zxraXPnA3
	 HDAqClzh28HFp3XXvupdFlFpLTOd3dC5XaKtWUPfzXPT7hVhRgj4y1z5GGeapxwbU5Evt
	 UUah8pSd65lXLLW9yrGUITxgKSKVlbAAwOFrRd2g7Ok43N4CXobnaUHnFRUI/ZYwVf5HI
	 vGoCsUrwsZ4laqSXW2G1LYb/8TDdPpRqDPv4KCsYCdvdjzNoNEEYsw4vi/rEaGvJ06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxvD2+rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F487606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxvD2+rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BC51F000D9;
	Tue, 29 Dec 2026 19:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572015;
	bh=Hgo1egO29sJyoeLM0BE1iBBL/Cdt264IDrA0LmvBmI4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XxvD2+rxesa5ZEfT0CAd7nxMpBNCayOIJuAvP+WhNNKeIUfxCAwojBzyOfwgwNZ9q
	 +bdRomgelhNx67hQLG2JiBLUGaDpVCte3TXWIp9M87ph8HyycIMkdhRRUfCFcRKPwB
	 ERTcVO8rtYGy4pHqvyyjAazKNXJhQ6+2YOiwN/1XMuGCK+5ESEcWii0zUORlVMhYJb
	 MuMvdWcUETFTYUsp1yEazxtRRkMPvQuEnRZV6gMKYtpkStodAa2W0d1kKsRnjh2C0W
	 MqBaTcdiIcomXX77V0a2JovNJGKCN7LLQUYaKBN5BAAJyLLPH1CsxyoV6aJ0cN/tTt
	 /wPMoOJ9kBGBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3E7F380820F;
	Tue, 29 Dec 2026 19:20:14 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] src/dbus-common: Add icon mappings for Wearable
 device
 class
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857201353.3016627.8627649590388236820.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:13 +0000
References: <tencent_09E85487F85CDA00866D808DA7B6776A0F07@qq.com>
In-Reply-To: <tencent_09E85487F85CDA00866D808DA7B6776A0F07@qq.com>
To: Tao Cai <294305068@qq.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 22 Dec 2026 18:15:45 +0800 you wrote:
> Map the Wearable major device class (0x07) subcategories to their
> corresponding icon names so that UIs can render appropriate icons
> for wearable devices:
> 
>   0x01 -> wrist-watch
>   0x02 -> pager
>   0x03 -> jacket
>   0x04 -> helmet
>   0x05 -> glasses
>   0x06 -> pin
> 
> [...]

Here is the summary with links:
  - [BlueZ] src/dbus-common: Add icon mappings for Wearable device class
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=9706c729f3e8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


