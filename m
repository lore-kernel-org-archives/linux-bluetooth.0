Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007214;
	b=iPefq3KHQnORCuQAigCxWAlyGd/rWs9mYvOPevW20ajTw4chLR6s6gDMlWdz0PARlU2P
	 zOLDC7E7wH87HNC97TaLSDbfXF6o7Qji65jXdLwx8fydzN8LXWb0ngg9woCLy5S6oocAk
	 SyikAX+K8eV9EUzlJb8Dzhc2N1J4qkpqBBIfyr0iVQVb0fIrsnGupLPjKdDjTYFtRVcW+
	 ioFsEAnHfhOonZfSZXVmkq+SYnuQEInz9ckPObHXqr1LtxeocZQTmkCYBbMA1rDvcFcWL
	 v2/RDKQFC/nIHzVC5lMfnlEYTgikdMs8v3TnDLsVPRI5sBydyU+StkhMDhXxLZq2Bpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k5O2mW+ZZ6x4j3MLdFgIy8bYgTsZDKGIY0PLyhW0Oy0=;
	b=ANX0Rt7kPmH+6pa0hh6GMgtMcAu7qgbDLCDfVkkEOGYdvHxx8LjTa+ShFSU53l2CH0yt
	 h7WwXsXlvhT2wdN59ompZ9UTKFjClFb+VMpmPs7LPoJRndbETLxqLKxUBlaP1QizAur7+
	 cT0xLuhR+6mGeMR1WveJ9B5agLY5rs95B+cJp4JmxIfs4LN0MNi54l//mwSCxMoqI0DoI
	 8bZ+qmFp9tktjvM+xgdMH+2p4D1WrECSdkxSrmWwTka7Pv9aCW6OQbe/mPZDRONAlkkKh
	 wssCcAcaXHNiLTJPDYJubm50I/GfxyU8Eon5Tk2ea18ba7zQ1SZ6exbkSL0L/7OadPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQJPd3Ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D0E606A6A4
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQJPd3Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6715B1F01562;
	Fri, 11 Dec 2026 16:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007214;
	bh=k5O2mW+ZZ6x4j3MLdFgIy8bYgTsZDKGIY0PLyhW0Oy0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DQJPd3Ir6IC8MFPIOvkWWF9rHUe922WTaOiERjjqyBU8VSNoRwQUppmnxkCwLYeaG
	 Ip+XjYA9l4nY+S4uwK3S8Qx4t4jCx6aMmSp2az7TzO+UTUylphZJ4y7uOOduBbBNDV
	 7n3uk/DaQZ2jD1HQrNLix4NtG/41eJtbcHMuLXPY4Xim7JkZ3koaJM5b5VLEFIXVYQ
	 VPc2xRQEvn4kz2eG459RhOaLa5XNRrdKya7YgVFgXwe5tz/HFpzWQUQ2Ly8b7ZSJ3J
	 3pTPhzSaBrtJtWleoTOge26etEGxC/WCWRVm0CjjXZLPqUr6DnQA8LgZAPif4eVVGf
	 XiNTYKmaxtdbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A7C391B055;
	Fri, 11 Dec 2026 16:40:14 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] mgmt-tester: Test a lone advertising instance 2
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700721289.797133.14380653394994533554.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:12 +0000
References: <20261126223610.1073605-1-yaroslav.voytovych@gmail.com>
In-Reply-To: <20261126223610.1073605-1-yaroslav.voytovych@gmail.com>
To: Iaroslav Voitovych <yaroslav.voytovych@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 26 Nov 2026 23:36:10 +0100 you wrote:
> Read Advertising Features lists the advertising instances that user
> space can see. Add a test that adds only instance 2 and expects the
> reply to list exactly that instance.
> 
> On kernels from 6.1 on without the kernel change "Bluetooth: MGMT:
> Fix Read Advertising Features hiding instances", the instance is left
> out, because the kernel compares each instance number with the number
> of instances instead of the number of advertising sets.
> 
> [...]

Here is the summary with links:
  - [BlueZ] mgmt-tester: Test a lone advertising instance 2
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=766f9ec42a39

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


