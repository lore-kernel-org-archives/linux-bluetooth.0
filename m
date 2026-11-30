Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068809;
	b=CQx8sCy/NyZWLqN4LfB0FPn+K+qqPrNASjukoN3qLl5c1kzRbIlqDSIMATtW2/wdbVmX
	 yFmNjdnd1xhI1mqBJ2uhMEnHU8HnehMRiUGB/ncJUm3/csQ6yd2ZeNYS2JZ1dD307IHt1
	 PGwuI0rbEcq0b0iR/JUksjpqQp6jGVOZmrmyr7LwdN3z57t+MouSyEU4EVZPJRg27tUmR
	 /huPsts77tDuZVQIcn9OwH2AXTghheUTMFqo1eBcfrwVTkyYJdgH28zCP1if/DhBv1+yR
	 pYyERamVb6cLvmIRzGypngkVnto4Fpoobwptrh3GTQiyKw/iFb+rCkFRpdwRnXtq8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=maAwRmoqwpZAF5SZXei8mWs5NfscaFeFgSQOGcs4C0c=;
	b=WfQhC61OulhkOnP2LeURr6tkud3l7cEp91md2aY/epYyQPobNLeo0WMngAn8X9mmYlsE
	 rz1eQ9KQT2XFWcvWwX0ZhMjP1va6QPbcm6U8A0s+5AHUNxBXTiwD8S/ViiCaYm+z+stU0
	 5iqlL4FrfyX132LRO+xx+XRjiXZItUhXMrJ1aGAIg/KZnoTb06YObkylaXl/l25iVJs/c
	 +Z38DPewNO11PWYNRPHFaAPDiKwqupT4nrZ8r+73oC4OZx/imuNMYSH6wM1rYJ1RNOwkg
	 xBNjUVO2FW5ieIXaqHBohXl8+xmcZk3Q+FaNxY4N9YiK6bIYgtMbkBvEqbW7aCStw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjOTjZww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FF7606A33E
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjOTjZww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001BA1F00897;
	Mon, 30 Nov 2026 20:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068809;
	bh=maAwRmoqwpZAF5SZXei8mWs5NfscaFeFgSQOGcs4C0c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IjOTjZwwpIo5wDlCOow6/yNipGSWZuG6ARIDecjudMryy6JEYvbMbYMD8g1jwRnNf
	 PSzX6nMD93s5BLM6lr1DHj/yg1R8Xfg5HWEDMQTDcmcEMmINowCQCrIzGhXIHrFK/8
	 wbTyGX5+ZlKZ86wnmlYp8bmicU0miPdAUQb3xcoAitgjPXA3zMxdOOXT+wecD5kg2/
	 nT0e7O0kO1YTw7O2jfVRcjvQ+aPH/UwdeNjVvMbcl12b1MOA9b2F2Ou0j+NjtBcCxC
	 hpSBY8Lh7A5W0BwqXMnWzmwE6f9y4HR0N5O1uAm5Fc47Gzkw91lpXsFvEze0a7Esv7
	 7mIsdFb3OeLsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB99539E8A71;
	Mon, 30 Nov 2026 20:00:08 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: hci_event: Use the fallback address when no
 Local
 RPA
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606880749.3991376.13341118875384697268.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:07 +0000
References: <20261127054635.3146219-1-weihong.guan@gmail.com>
In-Reply-To: <20261127054635.3146219-1-weihong.guan@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 27 Nov 2026 05:46:33 +0000 you wrote:
> With privacy on, a controller doing LL privacy advertises with own
> address type 0x03 (0x02 with a public identity): it makes an RPA from the
> resolving list's local IRK if it has an entry to match, and falls back to
> the random address (the public address) otherwise. Its LE Enhanced
> Connection Complete then gives the Local RPA when it made one, and zeros
> when it fell back.
> 
> [...]

Here is the summary with links:
  - Bluetooth: hci_event: Use the fallback address when no Local RPA
    https://git.kernel.org/bluetooth/bluetooth-next/c/f012b9f95d82

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


