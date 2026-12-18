Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630019;
	b=kWVXGqgvpLGvZvLxvJmH3Ewy6M+cp127AXm8DoCIizL9cenHgkYWokCZsi7y9+SH75U+
	 NxlWF1/fmYfJk669R5v+0CXPXUU8vG8aCcjWduP9XrML9sA4XKGvcTg6l55bO+bCPeGeN
	 YCAFD+Uha34azcY1zGJPUplVWZEuk5t5XoywoQ6Ya5WSXPWAtn9dRUOz4EJaqScOjTocA
	 EVIBz2b7Ni6+FV8gMJKwNQYNvOdG4PCuvD3r5d8qkMZAqX2OsPnireo9ah3JDtmUGvWK0
	 KVF28/bmhjef/xGY7+XJRskVBEGCNChLgvjRsie2EfGF0TT6o2IzTGwjS5CMlwCsiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HOZHoX2HIXuj150ItUgFP6X4MnVzQMQSEa9oQs5ByXI=;
	b=ABLUaJOiz5kkjVR5Q7kkcO1SdoBQYn7nF18iDGN5zN/oEjjdL/M8CBBv3mb1yCjzVVrF
	 TdbaFvf7a97zG50W6AV98jVGINizC918TI3bsuQJTvOpWh+LrmFe3x1NQgRkFE8SqfBlF
	 C9JfokaMR4eV7zdLPDA7zDAoir5H9/+CmsTSuqih+c0Cnae/Efzm61uSBfDDpynNm85+1
	 43GT7R8wOgvWM4wenGy5iVZFUUnl6MIA15TPQNXxjc95C01LeDCl4MPWtCe8LcIbf55dM
	 wkn3eL0h5yg+TcT1IK3UXVt4mCqVvi6nuDcmidxhrp3pHIG1ME6mhntB4vPpD+Qn5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SseShfl2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E1F606A331
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 21:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SseShfl2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1EB91F000D9;
	Fri, 18 Dec 2026 21:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630019;
	bh=HOZHoX2HIXuj150ItUgFP6X4MnVzQMQSEa9oQs5ByXI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SseShfl2Q/lGBVMtZqk44PbrnTMBb4fMrrZxkhfx8BiJF2e68vHarVB+aHUS2qA6j
	 hQe8qSwVF6MJeru60M8RJwnTKRM9lXmjdb0IekN6AWnYTAcfauIeMxViC7rEX/ZlgQ
	 6cp/cLeDCZjoHrb7DWvjpSnu8AYFPXRGfE33QuVoz2ZMWft/tx6oLgnU0IbGTp6gZU
	 lzHdxv53SnZZ8v7BfzcVFmYMqPWB8Bq2BQzc064alCVNjcLRdKkdCPlI9ecSkTKRcv
	 8hHUMt624ZliZgqo31rK0va2dI6vDgU1avkxRPL0Nr2850V/X4W2cnu0j83ucA+sqT
	 Wiu1uBVjYlh6w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9BB9392ED58;
	Fri, 18 Dec 2026 21:40:18 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 1/4] gatt-database: Fix use-after-free after
 AcquireNotify
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179763001749.1970512.6224043341023635377.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:17 +0000
References: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 12:00:22 +0100 you wrote:
> A pending AcquireNotify call has pending_writes as its owner_queue, but
> it is never in that queue. When the application goes away before it
> replies, chrc_free() doesn't cancel the operation, and its owner_queue
> is used after it is freed.
> bluetoothd built with --enable-asan reports:
> 
>   ERROR: AddressSanitizer: heap-use-after-free
>     #0 queue_remove src/shared/queue.c:243
>     #1 pending_op_free src/gatt-database.c:992
>     #2 method_call_reply gdbus/client.c:1078
>   freed by thread T0 here:
>     #0 free
>     #1 chrc_free src/gatt-database.c:492
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/4] gatt-database: Fix use-after-free after AcquireNotify
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=bd8d30094f53
  - [BlueZ,v2,2/4] gatt-database: Fix use-after-free after a failed AcquireWrite
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=6bdfa7da3985
  - [BlueZ,v2,3/4] gatt-database: Fix dangling pending operation after disconnect
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=462c1e9c29b5
  - [BlueZ,v2,4/4] gatt-database: Fix abort when the link drops during a request
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4ccb23048e49

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


