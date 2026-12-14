Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280206;
	b=rv22MvEKZ/GzXqrxCvKNq2JmOfEe5yTA1ZSg4VavX3RECe2tOYMKKYPIzkERCvRAX/oq
	 twx2JJNEbQWXQ0yB7Dz5fr7unmT5l9dGqiq6jXlGtw8GRowGIBAOBeWbDWCct/agjjcI8
	 M990WvjRAsqg6EVB8dPDlF5wT/gfK12uj/gIfxjAeIq1iApzLi8boKeIqWde1o2pgMSJx
	 6KulGf4e2C/TlS2Hx0PvI0aBuFanY4rkbUpU5Qr+mATSdDycsxW/zVjnsiV1xIZaYNVMD
	 xnnpzn6ruqVE7Eb8FhVjyW9rfmrTmoOYEtj1V94/RUDUVka3GCsI67TKCrQc0PBewhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oDcnns6PVNzIAKcxUzI+dXJfAY4phh3P6wdXrbyBgas=;
	b=ri4oXvSvUUakboGsjvY3yVlspCgGjjcQxTrBa9UkKVet8lJSDRSci8weotjjdtHyRGll
	 IRbOpPQS0HOr+xwtBxYZWJdBv0sBM+pZBhX/RtcKkpqc8uSdZgqQ5zB5924cFbuPnBJiD
	 iUakmX7Zg0KK+KJQylNOOG46TBJPgT/IsEmEbGN9oWhn42NFckRQztGFV9AZ08H1QCbkl
	 6ffpOGW1/HF96kkj8zWcF321hSPQ4M1TSPhtyjWslvwjdtil18QzsK+g72SYB7IIdjU04
	 zE54LsBHU4gapNqD89kxtNFuFKWl0BaNJEMlDo3kIKsqUKsfVkfHqdmbO/gb1gvoAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIlvbit1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97200606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIlvbit1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5301F00936;
	Mon, 14 Dec 2026 20:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280206;
	bh=oDcnns6PVNzIAKcxUzI+dXJfAY4phh3P6wdXrbyBgas=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SIlvbit19g7C2VHYUZ8wLQFVw1hiMnPD0FFTDugETNUfNNKPSlOT1yioKZKYsQJA7
	 VWOUC5FdRjPMjcIqgMHEL6Wb67jobWlN26pvjk200/Ug9sYmrVPBUPxlTTowQ/PLRO
	 FN/6KEmF91198pIItWelvmkCmxCM2IKLzzE2/90nKFXPHcdY5vOrGU35CwnF9Wx0rs
	 o5WswzX2PI/8gZCJA0eZ0nyRljafXaF0K7jfoBI5tP7a6qXESzO2nuAgVS5fn0OLDE
	 1xBhhF7uGqg4XCMnnziUHmwlZ/b9xT6ytfdpFyosd+hsX96SEsJwp3nyuHDySASG/e
	 dSdn5hYEUtkHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB073806672;
	Mon, 14 Dec 2026 20:30:06 +0000 (UTC)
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
Subject: Re: [PATCH v15 0/3] Bluetooth: Fix discoverable timeout and broadcast
 sink QoS
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179728020490.3649188.13061484628129881246.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 20:30:04 +0000
References: <20261214194039.1187754-1-luiz.dentz@gmail.com>
In-Reply-To: <20261214194039.1187754-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 14 Dec 2026 14:40:36 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This fixes the discoverable timeout leaving Inquiry Scan enabled, and a
> broadcast sink reporting the QoS its socket was set up with rather than
> the one of the broadcast, e.g. a 40 octets SDU and a receive MTU of 0
> for a 48_4_2 broadcast sending 120 octets SDUs.
> 
> [...]

Here is the summary with links:
  - [v15,1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
    (no matching commit)
  - [v15,2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
    https://git.kernel.org/bluetooth/bluetooth-next/c/1d0433e479ec
  - [v15,3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
    https://git.kernel.org/bluetooth/bluetooth-next/c/9e5794dc5cba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


