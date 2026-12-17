Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526212;
	b=GzrMnnFpAmIP26I0vz9rUfO2TF9o/pqSGwpQZGYuUyatbAW0KCR7m8QUFlK5EIC47m5c
	 ZPuGzljat8wQgpRvH5zYj/ofeD8pu+/gFXPsvEm57KKX6sqz8VmvNkk9vyq1aY5mvRHlQ
	 GcsCwsz1pPtRe2ZaoT/Z735f0BvrJoyrBCnBlk196DMF/CL3TEn7+c//6qbXDtH7zBNMK
	 EHTOS+rDoakgxzKyU0UMEWO94YN8AiWiSy4CZYmlYvY5yps082O5SVa5FbsEFOVWbokGt
	 57f0MqG98/Ahd8vpl//Sui5A7brBXTtsibbTaocWtuMhwiJGpMiTo0Q+/pNzfMsSURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526212;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RkE7IM6BTsARtxu2JIb7WhbJnPz8HcWkFplQ/iHxXmY=;
	b=tUqReAJQQQ+nl6FrqJ/7PYx354uImy4RSdU2dT24gmxn2lUjJJoUZJlhLvJoISuTZlgj
	 akOd/hmSApzdX2lUHSsmy4VhAtRq80kZjP2BtQ6EezgljP9NMwvvfGUJm5Sgq/pQZKfXV
	 VgxDz0T0WvISvTGVl95nYRXRjmYgGXI27aBGW1tjH4zJwvwZx88++FRc9RPJeGDektuGM
	 viZvmsC57LxiJyRo0GJviM8UhdzpHnlNimsREGwgPBiZ/FJQGksaDLdHw7nnhLrYsREjI
	 tLUL/KUpNPJUHABZp3CLLbVXCa6RdH/Xq3Qnqt/uRAJNsRIfLkS19Ec4b8ibn2TZKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScL9CcOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC1B606A332
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScL9CcOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9FC1F000E7;
	Thu, 17 Dec 2026 16:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526211;
	bh=RkE7IM6BTsARtxu2JIb7WhbJnPz8HcWkFplQ/iHxXmY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ScL9CcOxi+GTxZ+4bXaM9aopzkXj4kUniBFX4cdo4B8n8XDjNs5rqQqBUaJq0YFwf
	 dLoWcyhqNqCanepC7MeCH0ek3vS2VlNTcuYUU1Uwg663sVUoS8nis1nC2PHYwF2/Z+
	 yw9fy9w5BJudKqQeijgYh4zy2xAB1xiV8Un0Wf5sBPQ6lGzJ425mqFUeC8ye74tX2D
	 j7P23xOjDy8iCJMjbja7S6Rs+TUPzBHodTeWSf9SaKmy3Dmx5EnuXSUyKSs5f36EPM
	 bRxQsahsYcGBQ4kBzyiIW60ttLGPZljJIjD3hgUJj3GsQPa4ScZn6/kgUVz89vZypI
	 OZExNhdCroqqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D4310380823D;
	Thu, 17 Dec 2026 16:50:11 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: l2cap: drop empty ECRED continuations
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752621048.553725.7461074266656800085.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:50:10 +0000
References: <20261217145604.3923439-1-shawnq1@163.com>
In-Reply-To: <20261217145604.3923439-1-shawnq1@163.com>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 17 Dec 2026 14:56:04 +0000 you wrote:
> l2cap_ecred_data_rcv() appends continuation skbs to an incomplete SDU
> without checking whether they contain data. Repeated empty continuation
> PDUs therefore increase skb truesize without advancing the SDU length,
> allowing a connected peer to consume kernel memory while receiving credits.
> 
> Drop empty continuation skbs before appending them. Also free an incomplete
> SDU when its channel is deleted so the queued fragments do not outlive the
> channel.
> 
> [...]

Here is the summary with links:
  - Bluetooth: l2cap: drop empty ECRED continuations
    https://git.kernel.org/bluetooth/bluetooth-next/c/1e628aa35b46

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


