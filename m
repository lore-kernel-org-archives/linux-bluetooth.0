Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279607;
	b=HuaISqu+MdDJb8j5dAb9CtciABJPLR7dOBf4vLaQkxZXobO5L2ym6u8yoi4pNC942usS
	 +FXzbLivZrYfRfghPVRwohpzhQPmRIpahxl6Tsr8xyz+C/WqrgyJEUPO5Aeu8PTHmSYAl
	 GoM4oWREP9VUyHkU1sRN7VieQnSdILdz8mT7KSFLgk2IBevUiFUPTo+lH2mwbVV8phqH6
	 sjq9aHXIgisRenVdNtK9LObssqwAqJuPEIEBtlldb7QqDBZ/2PjcNSrmnsn6edebKcn9R
	 3LgB8UWhPtT5OAy6keFLJNbnUERoLsH0KWLzJH+/omYnO9QcqechOu2sGQVrnUuGlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=h6kxk9qMat2blUFQCjzz69gdaBrOkRh60ad4iCKkHak=;
	b=vpFg3+XIvuIcmGZdvYX7nDkaFGO9cwKbe0KAf5hrf25jiK/9zyZ6cxhKWsKWyq6oKsyz
	 ttm2RYQ8b8E7BTGC89TU8z8gYjTf1n6J8nr2u/Vct0iYlrdJ/dWdMM5k/JVpEB17wiiBk
	 b/Gita/9N6Kg5XaYNSNzbIP3w1N8es+iO97E1II6thTdNsuZfvXEgZ1dhjWZ6bIL0VPsO
	 0phHPK1Lp53coOJiufO3VrBxBFldTDyRNwCbq/ha+3E8toR7nNkli8rqp9BJ4b8C8OYkE
	 IbnTo9ojpACYlwNzJB4+bxSNMtFhzCbsbg/En/8JzWBc0aUwUwjXAlU5Sqy2/1zVLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ar7WSh7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B5D606A322
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ar7WSh7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16BC1F0156A;
	Mon, 14 Dec 2026 20:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279607;
	bh=h6kxk9qMat2blUFQCjzz69gdaBrOkRh60ad4iCKkHak=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ar7WSh7TVD0vTM9ISKkEJPhOBKeEZqyvZIB9N75EqA4iJN2sNzESFTQuSdsm2SxRF
	 CGerXTOb8o+8+zjMveWoO/IK4lOl5RFMeXikMm0aj61M1JI1scnTfEHi4qG3rD1UPi
	 ymI0N/FtQhRwcjamkMf5TGIqaZ5rsULrJpDDRzu8zcXBIz2hbpOLp6efsgUZvA4yeF
	 k22wg9AEx8TsPNtHFbapZpRY9Yhg+feyXVw/Xtija9t/0Xm4DVOqERETXRJEf6BjRu
	 Cp7wsKCVBG0e2d0wnrskbIVJ3ocIL0+SydY2Ei1qHH1EH28XnItv9D6vHGalC5W7+i
	 8SU5/iMuWZXnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A1F3806672;
	Mon, 14 Dec 2026 20:20:07 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 0/4] Bluetooth management and broadcast sink
 fixes
 and tests
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179727960614.3644642.16881030395806632664.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 20:20:06 +0000
References: <20261214192527.1170503-1-luiz.dentz@gmail.com>
In-Reply-To: <20261214192527.1170503-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 14 Dec 2026 14:25:23 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> The maximum transport latency and the retransmissions a Broadcast Source
> sets up its BIG with are not sent over the air, so a Broadcast Sink
> transport has no meaningful Latency or Retransmissions to report in its
> QoS. This omits them and documents it.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/4] doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=9c70544bf3e4
  - [BlueZ,v2,2/4] transport: Omit Latency and Retransmissions of a Broadcast Sink
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e77fa2321b34
  - [BlueZ,v2,3/4] iso-tester: Add broadcast receiver static address tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c0a730900122
  - [BlueZ,v2,4/4] mgmt-tester: Test discoverable timeout during suspend
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


