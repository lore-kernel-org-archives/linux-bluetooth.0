Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163010;
	b=xQAVVo75UK1popWXjmKX516m0aMxCDkIIA0BBk+0GGGbVxHIOsdOfxplCP1AP896Kt7U
	 Eia8xnL62VSAYwKJAe9UNSXXThFY3EW20LRdiRtwcUHZAqwxkRdmFkO1lTMyQq+s1IIkL
	 YMuazG/doiTc80bum59Mm6XKbRTu4xCxTfCRpFCR7/7SifvXb7BEa8/2zr8HzauhAL6Os
	 x3hzitYdPTGD4DiIJmof4iM5InOYPKKeJBKhiy6yLajCmTdBXwaFNavGTV50yWIxm7l5o
	 4iHW3LO7x3KbMa6l8A5f9YBTH7AbzVGg0zV3XT5HRKDhXuRVjEQoJgTMunNgWI86cWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NzuU0IH8MOIiB+ii1JcfdmoMdr0+lE+WxqD3zfdpaJg=;
	b=LJ8ljwDEqDyTYInH2ptQfEEJwSKQ87dpDcrnmZMAWusWT1bmqiEDb4Epu2y4L9xq+QgQ
	 Dhy1JA8AnrNpT1awQCX/L2feexW4MK4owOuHpuvnuRh3auu2NVrS7aEkC+Wes1mn7XM5v
	 EWYuCnXHOf9XbPxeXX6Uck4WSoPU3SIyHiMkC1yMsOFIRo8O+lz6zXYVYnCNhMhOnAZ3o
	 1N3FoV0ZYXh1hojU/AM56gaLsP0q38Q5oNwf/T937SfpH5gwSFeCcxt8PxFbtMd1izi/R
	 ex5tmWvSHeXwGbx5IKHswFYinCKSnbnFuYk0bWiMwFw2DRpWbNsTqKwy9Zw/Lf0CBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWabX77N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4248B606A31A;
	Tue,  1 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWabX77N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D0C1F000C1;
	Tue,  1 Dec 2026 22:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163009;
	bh=NzuU0IH8MOIiB+ii1JcfdmoMdr0+lE+WxqD3zfdpaJg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MWabX77NtvDoQQb1cWb4h5UXpkP0TymqxpwAZCyqq0Iq5fI7eBGrVsqyu8ptjpKod
	 K6Rpqu1TnzVHO/0HPkqjHguz89/12/F9iUAY2m+pUiOp85SrcZhK6eNtsSgfHi+tGy
	 kdc2jaZBlYYnfYqioZcn+vgNV3/H/zxAY1RQecs3pwfj0H3UuQWB1r0zgolvDJ9irl
	 SAVFUCMCHi+j1P66t7dwBdLyAc9Wb714jS28F+fMe18tLPAXyUsns4rOrovsDrxdmT
	 kTH8/KzwcFauhC+GcKwzAoG1xliJFWVBv4mRnDMC+YpUJaZzH/APqaDnlhQVMij58Y
	 X2wHW1tMOdPmg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7DB380821E;
	Tue,  1 Dec 2026 22:10:09 +0000 (UTC)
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
Subject: Re: [GIT PULL] bluetooth 2026-11-30
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179616300850.1032040.11187506973336952408.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 22:10:08 +0000
References: <20261130173722.334272-1-luiz.dentz@gmail.com>
In-Reply-To: <20261130173722.334272-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This pull request was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 12:37:22 -0500 you wrote:
> The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:
> 
>   Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git tags/for-net-2026-11-30
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] bluetooth 2026-11-30
    https://git.kernel.org/netdev/net/c/0a0ed7e313b8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


