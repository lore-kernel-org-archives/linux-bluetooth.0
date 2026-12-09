Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835019;
	b=mxYxD6CPp4gl+MMwZAOInOWm9fZhtW2nisC05RCAme+c5B4J7O0AfwXO1eGT+YrsnwGj
	 FznsJicI5VD0BYYIW5h0WVdmGXmkq42JUZzKWyDywWlQpCTGG2gWNa4D+1o6KQZOWiKfy
	 iRUM+nop0OlMQ9Oy7mHsCtx0oqB5YmSjXYCbL6PvC5j/61eqz6zt71jtxNnaTYUnJDVgR
	 K+yPJuGgs1aI8ADywwJCQ9274wAzHXwJNl1Ntfurm22L9wQ7GV5P9Gmu0yJEE+TbqOTvX
	 VKdDcYZ2pIdnVZf12354arT6Fi7GzdO2HcbHDoJ0eoJ+srLSvWaJSOjw9gIepI/bcjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Qu99t6mlIQ23vrzxSIh35cTiEvxnQJ6Ws+E5ejyRNog=;
	b=Vs1aCeSITOn/dxajVsOcFJEdAO4iCHXvf29LPGHnLjcf35bw6cx6ilIQUY31FZXMrcim
	 mXPMEYkjGBRfUSEN0bV0m7K4p7AyU8ioRao6bInBCNWlhB/+mxcjy/HgA/bIuf9OsTvAo
	 Q6xTMp1Wvxhyuwd/cjqjtn9/DoTTeTutQepzv5uAAn9co4gV/liiiUpPxIqcP63Eh4P+r
	 hbpUWNBoKPswqkJ4DSTU8nVw17OiMWpOX1Fci2oX24Qmc6vl0iWS4ztK1osR93tLSpeiC
	 zerHHgceskionr9d/NGuO6nRTohwahGKWuEJkQFruE81qnaRvHG+C6HJfWhNXJLPJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BngsMED4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C799F606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BngsMED4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43DA1F00A06;
	Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835019;
	bh=Qu99t6mlIQ23vrzxSIh35cTiEvxnQJ6Ws+E5ejyRNog=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BngsMED4GgO7JAslK/Ly+d/gblY7ZOvRX1rddpwHNACNtfyq97a7Tad3HQy2W2Jnx
	 XkurV+ukg2k14MYTi1zQ5ugdj8M/5uOwpvs5Ky51CyFz9ztJK5rm2LeJhcG7kjIP+O
	 tjn1M4AGHvBlkTAYlQQtvwcDkc6lMVL8TdzO9ou8nR8g5yd78iXvy+59K/IafG8Q5V
	 M/HFAfTzVd1smkmQNfs/tbEZrau2ZDOUfe3Z7HLZRfGKE2mNmuudZ4rxittqXbNHNt
	 B6zFaq3sHfWM8KWjLHn1z+5jBH1CTwA6RGauUzSqYTXeFDvPsm5VzCVA8KvID2/gPl
	 WHc2cMo3kpRBg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B9F3809A33;
	Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1 0/4] Fix CIS handling when disabling a shared CIS
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501815.2493506.9304571673803460030.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:18 +0000
References: <20261208160240.2562975-1-luiz.dentz@gmail.com>
In-Reply-To: <20261208160240.2562975-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 11:02:36 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> When both ASEs of a bidirectional CIS are disabled, the server
> terminates the CIS as soon as the Source ASE enters Disabling, before
> Receiver Stop Ready. On real controllers the client may then see the
> CIS disconnect before the Disabling notification, recreate the IO for
> the Sink ASE and have it marked as not connecting when the Source ASE
> enters Disabling, so on the next Enable no CIS is created and Receiver
> Start Ready is sent without one, stalling the stream.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v1,1/4] shared/bap: Keep CIS until Receiver Stop Ready as server
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=60715f710a36
  - [BlueZ,v1,2/4] unit/test-bap: Add test for disabling both ASEs of a shared CIS
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=22e80e90cb1c
  - [BlueZ,v1,3/4] shared/bap: Keep recreated IO connecting on Disabling as client
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=892266214b09
  - [BlueZ,v1,4/4] unit/test-bap: Add test for Enable after CIS loss on Disable
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=2d0317abf2d1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


