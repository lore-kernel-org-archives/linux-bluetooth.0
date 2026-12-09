Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835021;
	b=gDqmjZo74UVRk3KL+MfSKcxyxMHR9twK6b/yjz/ZlUE8ckTt142QXyDB5TdoiYKB48Up
	 90Id7l+a59XEm0b2EV0gLyn4kB+yNgq4ji7dWWzqZwPQV4tDgOTpK5VL3a35bZ4hDBtt9
	 y/udNrJbsM+ZsNSigrgK8LS4bNfcOB6Cv8+XjBeXB80fhAQkVIjNh5lUxdYHDr7S7Mg93
	 J9cDBxmFILYB2j7GDpjz8WQmfK5AyFD60HYnlUlwhZRbwnyVG5hqfMgBML/8JEjkU7ZkJ
	 wQ9ng6SW1wH6SkLom5ppo3Lo7b9+SWJbaC0M37ZSaRBNwQ9tYT6O25pJbAESRwHKzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835021;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aaueDccu2hQ3PEdWtkdJvsb6IYPfj8kFVa1cCXWwCdk=;
	b=ZTLYjCyM+3S2drbiPyjYQyBYylGVnTHVX3BmzXAfL3ynuRloWc6rg4v2BalxQvow33Xs
	 /8WnN3Uhtp4/JoUA2IL4firWvbKDf3B7xE592cuWjE9nEs3Ebn0yNgaE3fhVQkdzSfQf+
	 J9kxucJq3PAk9lZGbdmShHEyhgFUq2ErEHIOomr7Sca7c42Bv8vZU7mBSH1Wy9ar4fpSB
	 4ZrbqxdwB3uMqVxOOLHBiDnic2ZyyEI3d44HWadEBDZ1SdnFuxZkncrdL7BQD4MOb7Q8e
	 UrN+Wdmw1XLvFcvGqv3vpzg2w7cD4VnFc5TaHoaUPwysqSG8TyzMl5rbZRwRO9JXAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ity+P+f6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D620606A681
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ity+P+f6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01B21F00A10;
	Wed,  9 Dec 2026 16:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835020;
	bh=aaueDccu2hQ3PEdWtkdJvsb6IYPfj8kFVa1cCXWwCdk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ity+P+f6xonReDuPBPGz/MdIszsKb52gg5jsZG+FvvY/w+QZV5TJ7Zzv2vSrFQBcw
	 cYdMeOzyL5YY8aRaD1q785DJbRKZT3Ns+sCJ+Embnu5t/QuQiwHBO0zpHVq//X889z
	 8Ld7aCV3AdKYysKxleWEl0Ht6Mtt71Gf5eFm3Zlx0dT54IxcL1wyk76H47yfksxGbK
	 8xR2eJIc76ucO7aHOfhmcSyzLn2WRZ6XyFlumCMxnWbHIj2YiPIXW7vg1fPlurcg9L
	 XZcpaCWaTk0BvOSXUjSX37uCxYBB/ikfGw8dMbjw+Xq/k08KeU7yYWxqht7PsvjkBN
	 JWwJNpOzS9zCQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B5D3809A33;
	Wed,  9 Dec 2026 16:50:20 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] device: Set Address Resolution on bonded devices
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501965.2493506.5357988967261974620.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:19 +0000
References: <20261204164201.865006-1-weihong.guan@gmail.com>
In-Reply-To: <20261204164201.865006-1-weihong.guan@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri,  4 Dec 2026 16:41:58 +0000 you wrote:
> adapter_set_device_flags() sets DEVICE_FLAG_ADDRESS_RESOLUTION, with LL
> privacy and CentralAddressResolution on and the device having privacy,
> but only when another flag is being set: on Add Device's completion
> (devices on the auto-connect list), WakeAllowed and PAST. A bonded device
> with an IRK that is never added to the connect list, such as a GATT
> peripheral connected with Device1.Connect, never gets the flag. The
> kernel then keeps its IRK out of the controller's resolving list while
> scanning with the accept list, and once the device moves to a new RPA it
> can no longer be connected.
> 
> [...]

Here is the summary with links:
  - [BlueZ] device: Set Address Resolution on bonded devices
    (no matching commit)
  - [BlueZ,v2,2/2] device: Set Address Resolution on bonded devices
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=66f54eda3fcd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


