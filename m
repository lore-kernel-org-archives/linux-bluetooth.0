Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524407;
	b=LD474Zgwe0w783vC/hubGbIfwMeRN47so0vPg/0cZy+kiyxzKsE9bPmPI1Aak8vgaM6E
	 kf9qx/3vIqnvwyQNQIoA9If7k7+4SQEwc6tMXttD9fi81T94om6PoLIGHzqaeTQro8gvj
	 C5VbeYwgvHfOtkIkrSINDcXdqtcaOxhL/zqaE7b8ozTWNVVshzlJoQ+Wud+R25EPdfIX3
	 sYWNU2Ydj2T3WEPmT05myxjqh+ltoR8XiZGUK6FkRj6QWwK9Q3ZU595EpMvze1Ck7GHf6
	 qWGLo1VV4PymMUIAFsX6xQ0NSd4cBjyjh/x9FnP+oSw7BDyboFYrehVNr+wFWjCdOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BHpUgpggsj3knnhQ3sptvw7RBAdoO0VP+7nERgSqwtI=;
	b=Lz1Bo4S57T8ud1TJ5tYQs22WYLS6NYZ78RGVwuXKlzVAOb2MIB6EkMIQZMQWOSSEb0jy
	 adJuwbOAX2t5Swc9CO8naf6A2xCMZu4aZVY+QqHx+W6XlwcUeuu3XWXtv6i4bLQCVtE0J
	 dO8adwWxbUzvCwVyZGFGuhhv6hWBbFkzj70OR30WM8Q2aRtbXxkBRKQKa5i6hGVO2qLzB
	 +h2OpCnxaXQD+DvONuAEryXxggirtoztiSUee4d2WPZtWaz2nbCSHXAur42exBzsnW9dF
	 1AVaeE3PX/nKgc0lcQxy+E5fkw2y8Fqmp9pzLHNnh4TaQuAXYUDd3WSk4hk9yBNr+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1t2Kt9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C069606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1t2Kt9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B796F1F000DA;
	Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524406;
	bh=BHpUgpggsj3knnhQ3sptvw7RBAdoO0VP+7nERgSqwtI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P1t2Kt9s+QhoWksX3kttLoa4fBwKb2wSNVocz0cIbJDjr73kBquX69aIlobJF3Ybr
	 /+NnSYP1R8IUa9v3HlB0xG4xqlcv2hew3A3G0raeCT1HeviTDmjeXjkZ6ZUV0eKyrk
	 lyJeh0YS8QeW3tAnb+v/qHbPcu906lwvd0ypIuNXsn3HDwD99QyueBXu/GMuY8J64T
	 +gyqK/Cpyr3OaZ2eDrXiM6rPct+1Q5Ts4n9ERiDp41ywLemoDoT8QAZ1lojKjWd0Bb
	 U1Dq2BWBIIyCOQ7h9iJxQWPsH8wd9nihYGY6bQdTPBNfCVOIULz0YBazjIjV55LxjZ
	 cJv6dNUnM4FmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC85380823D;
	Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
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
Subject: Re: [PATCH v20 1/3] Bluetooth: btintel_pcie: Fix recovery from a
 failed
 reset
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752440549.63488.6097070870875875866.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:20:05 +0000
References: <20261214203457.1348942-1-luiz.dentz@gmail.com>
In-Reply-To: <20261214203457.1348942-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 14 Dec 2026 15:34:55 -0500 you wrote:
> From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> 
> A failed FLR or PLDR leaves the device with RECOVERY_IN_PROGRESS set, so
> no later reset can be requested, and a hardware exception whose delivery
> the reset drained is lost with the core halted. Fix the existing reset
> paths:
> 
> [...]

Here is the summary with links:
  - [v20,1/3] Bluetooth: btintel_pcie: Fix recovery from a failed reset
    (no matching commit)
  - [v20,2/3] Bluetooth: btintel: Add TOP silent reset hooks
    https://git.kernel.org/bluetooth/bluetooth-next/c/e2f15cb01d5e
  - [v20,3/3] Bluetooth: btintel_pcie: Add TOP silent reset support
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


