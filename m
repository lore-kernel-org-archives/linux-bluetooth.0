Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007216;
	b=Gaawj7dE7JfNe/GcTPEwzYrC09XIUX2y+Ljjx/TXnGUOr5EH6YqmBNkYNN9Ym0mrwM9f
	 KjflmLLDToyHAhlsRW0xGPtJr0FDPy0Ug/+KktZ0VMtN0pW++B5QD5Jcc4SnqtUhhxPTC
	 UyoSoHQVYMiW+bbwxiWzDPmFSJ5yDU+Wm0yRygS6S4tcKR54H7ekMiJgHQim6OIOqLvEm
	 CgSzcS4wQ31MFPbjTHC7xFphWFfmoom42ksaUJfBSVOoS9VBtBrcdIb3czzN0s6bRsT4/
	 rWbyovpG+Ir3NRl5BEbA0YY5/TSdyMS4kZMh6ZRN9JI7jlY7aC+ohVSrDfLU9C8zLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XCi1E2wXQCI2zDua0EWYd9hbMMkBZMJwxB9uNS0Iozc=;
	b=FE6ZVBvjNhHIo7/ILKq6Ha3gw6jY8reEfkMLYBbgBEtAMOsK99EkN3uNSynmGUL4Njcw
	 yYJyEEnExohWV52CTfWYB0Z6Xk82LIq4bhxhUuOUZ0lAn8atoUcoETQP5pVU22CFKkue0
	 K/oVgmys+n1TMREKcdNKWIePAun9cIkE5wzcEUtiyQcpr7pkJ1a4UUW7n9MRaryMlgYhq
	 L6D7Uht5qofMEhmZ6bi+nyEb/GgeUCCpq5SXz7Upbznb7xK0zVF35MufYS8CW9ywLbBMK
	 Rcj32W7kEnctiE9qBgTXOThKww6jCfywijXQDmhKRPoDcLny2rY7t84HXYynXY5f91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMXZblBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FE760A260A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMXZblBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6C31F01566;
	Fri, 11 Dec 2026 16:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007215;
	bh=XCi1E2wXQCI2zDua0EWYd9hbMMkBZMJwxB9uNS0Iozc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FMXZblBnNgjZELKcbxE+tI9QMN9hCNMWqolb3hob/UgKypz/pltwoZuOwyEKOg4Q6
	 HX6dL/0geS3xdymxCrKYaskvFQRFPblxuP7jSJiqtp+PddQ04vcodQi6FqV2V4BTo4
	 YE5UdLhh23LW/9G9CkiUtfIo0Psy0t3NJtfz/SBm5XhvALH2ND2JR07kXxSO1Jzvf3
	 JmFmWHikKBR0MR0CJOETxnAS2+fvMLdiDATdkOf+qZh2BQSZlKuscBGlbDMrBfaGaT
	 IhjtthdEf/YvY7AzcEbhBEC+pcEkD2WL2QqnmFexfSWDENpGXx+GDSVWXRxsKE8gZ+
	 xtYZsekjDdShg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B8E391B055;
	Fri, 11 Dec 2026 16:40:15 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] asha: Unregister endpoint when removing device
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700721439.797133.10107989739654641974.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:14 +0000
References: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
In-Reply-To: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
To: Andrea Mastellone <artu72@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, arun@asymptotic.io,
 cochcoder@proton.me

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 10 Dec 2026 18:11:07 +0100 you wrote:
> From: Andrea Mastellone <artu72@gmail.com>
> 
> asha_source_device_remove() frees the ASHA device, but the endpoint and
> the transport it registered on D-Bus are only removed by
> asha_source_disconnect(). When the service is removed without a
> disconnect callback, e.g. when a connected device is blocked
> (device_block() calls service_remove() on each service), the D-Bus
> objects stay registered with a pointer to the freed device, and the
> next GetManagedObjects crashes bluetoothd:
> 
> [...]

Here is the summary with links:
  - [BlueZ] asha: Unregister endpoint when removing device
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4292e8c5b41b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


