Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007219;
	b=m7nvXlS+Y+6XtZodt/cowcqztJ8kEdFufRUJBklZG+ZD9TD1/81ufkYfIB7Y41RxBw7v
	 ij8MMBtVtvogvC3GK3md35G1Bxw0WR4rqwTqmIDlXfAY+4vbHJ23g4XqURHq/TO0i7pBz
	 RASHJwYrMeEVdpjtl/gV33Buu5CfpRlR8gYMaFUEL9cyGKSZsxHLPq4UqGEADPtNUiBnU
	 QyZezHtmXXQ39GuWOyFjf4o5QVIp3egGvWtt4ujYtxOXDIsTPj3+n1hrLMSfhQ9YfCNah
	 6iFI7zNkXTAZ7/iDVtTfUUM7OcAnSRJgFHDuldLhbp8XUeNNYSszuFftz/s8uKhKk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007219;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sEsKprXQMQ7JZ0iywFujaaqyxb8ciPYGX7FAxKk0LpI=;
	b=Cn4wbpCAerMctna3mk3OJCuZnVtZcujzHS6cX1Txy51PXweb8AcdbnlT7UxQ0o+h6eXz
	 Oov8esYNnTqSxvZD/crgIH+EgiIuJ6Sviw5oGFCiQCg0ZpBzDRty8TJ3sDOQnnD4pkF9Q
	 cKWPcHDEsih8UtFZAzqITmOxvI1Nu/zk7BVNkP/CaedhKausxglBNnaU5H2bq3qfyPUdQ
	 OadRPkxl+jucsia/szSm71HqTJjS66l15LS30425f7LR5IcR8+331pAojRSjfnzYMQK2F
	 TVcTgPmv7FIaViqPcwsCRA8Ztjb5mH52TBDQ1i2xS++DHKQz9LxYQxWLdr3HQcKq/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krTb+6VS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA6B606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krTb+6VS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF231F01562;
	Fri, 11 Dec 2026 16:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007218;
	bh=sEsKprXQMQ7JZ0iywFujaaqyxb8ciPYGX7FAxKk0LpI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=krTb+6VSgJqP//OPLuWrDtP2otoP3asCHTK9Q2xfjc4dVZNbzki4nNW1Hc4W4/OxO
	 cV7HI9E+X5hhyI0Ud+gxh+8wijLSkI+ZHl2AZV6/ivQSwpWyjb/F0p1DVD2hOGBqmk
	 5+HGQcg4fTPOEnk3+6QhU4YhCCLfdFc24j66r7e6h6wrXhzZYv4UwQudSzL0ToppCB
	 dooERei4E0lEK+PiWY/xYVTrYF0a/BLiCu1gLY1fXkhRQNLC8HeFbGoBYFVJwHgk7H
	 cKVy2uyRfMXzvMTwM0vBLRuVnqzHjUQKL1U+vBRm5QOsz4CrnnOh5ipa9MG1PJpYca
	 ouFBhUuMMvstw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3A9E391B055;
	Fri, 11 Dec 2026 16:40:18 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] iso-tester: Accept ETIMEDOUT for Connection Failed
 to
 be Established
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700721739.797133.340667684418239892.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:17 +0000
References: <20261124083322.1032061-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261124083322.1032061-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 24 Nov 2026 09:33:22 +0100 you wrote:
> ISO Connect - Reject has the emulator reject the CIS with Connection
> Failed to be Established (0x3e) and expects ENOSYS, which the kernel's
> bt_to_errno() returns for any code it does not map.
> 
> The kernel patch "Bluetooth: lib: Map Connection Failed to be
> Established to ETIMEDOUT" maps 0x3e to ETIMEDOUT like Connection
> Timeout (0x08). Accept ETIMEDOUT as well as ENOSYS, since the tester
> also runs on kernels without that patch.
> 
> [...]

Here is the summary with links:
  - [BlueZ] iso-tester: Accept ETIMEDOUT for Connection Failed to be Established
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1dc8af9473a0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


