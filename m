Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158207;
	b=fTVVNRf5BtBen0szb5SCXlyySAztIp/d3pyM561+YB2Hvcl7P4PWOaywPaEknvt/HW3a
	 ttUkbnxHUmCJf8U+sEjPeaQNyk814hqcX8lttNwiy2Jlc0iTXSDPGeRtfQfNbso8l2u3O
	 WNwSfKoe85AcZ4hXEY8BTAYNUec0n/1GZV1P7gPNsCVwyiZ5VW1Z+PxaCzPSn0v2shhzv
	 a+b3KfDw3iOHuuJwwZH6+azyhPDX1iqLtpppJPJfVNBFWVBJTYM+xoPfNySf9HDaXrfo4
	 UzHP5p3uTDuId5D+bjBqPtqUvz8wpCOY2Y55zQKtcCo1IwWG6UTWefUv1AZBO5/uMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=23o0m8Dw6dkOZMc/W1lhry1Idh8b/sKLxfk638jm0Dw=;
	b=o0dZ0Y9r/8yUZB7Yx9Sr9AQNUrDaFR8mxXCb2VenpoBNt+jQxrJ6unq20ANCeQuTwMwe
	 iGZwbzvz3gipauZMAVtAE8AOw6n5PKGN53DAhRUE4Lc2no966sMouhWHVOk0Y3YDFhHow
	 5GZ7lVtIpI/26KRZBgzVEE0bhJOAYcjgtYP4x5c9AX059qwEKLau1ra4jOL6WbL0Um3Em
	 k/yezEjP151KETSoMdYRltuXNvNgDEOREvQelDJffurk/xVPYklKYS6PxXvknQp5Zr1kT
	 moGvAWSQpt3wiJMxpbZL8Ija7We8zE/6eRT8zzqrnYt7K4y+eLLt0Wm+e3fvEF019eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXvN+ncY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9FB606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 20:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXvN+ncY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE201F0089F;
	Tue,  1 Dec 2026 20:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158207;
	bh=23o0m8Dw6dkOZMc/W1lhry1Idh8b/sKLxfk638jm0Dw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PXvN+ncYeoS45yhi1Xo9r/Aq8A5QAGkFZWjrqeW3s1Bz6/N6xcb9j1I3AL7yyievM
	 zTzyO7u3VDU2T16GNzD5znJZY+yXjKXsO9PF4aK4v2HNSYRUlRFNlRQxsiHTF+k9Uz
	 vogwIj17G4D7lEsVWJYVs9XVkNOVCFeWqb+tx7IbJz9VQw8MGs3L7r5rkqanOj8CM4
	 jpLT618g1wZsqoDUFzui5abdKeu2FYVWGZhxph+z6Wi/hbcCxlMUQCFVRbYSscy9VA
	 iMPfcWzt8g9ScH/6fvHgssi/6naenFrYvYk2Ils//gpVV1ag5S8MLDeJxVhrlEiUD5
	 Qt/y4WVIkQRoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7173C380821E;
	Tue,  1 Dec 2026 20:50:07 +0000 (UTC)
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
Subject: Re: [PATCH v12 0/6] L2CAP: Fix channels being established with
 insufficient security
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179615820625.1001355.13416179778202339023.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 20:50:06 +0000
References: <20261201190325.110874-1-luiz.dentz@gmail.com>
In-Reply-To: <20261201190325.110874-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  1 Dec 2026 14:03:19 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> l2cap_security_cfm() lowers the security level of a channel to the one
> of the link when encryption completes, and accepts channels waiting for
> the security to be met as long as the status is success, so a channel
> can end up established, or be offered to a listener using
> BT_DEFER_SETUP, over a link that doesn't meet the security level it
> requires, e.g. if the peer disables encryption while the channel waits
> for userspace to authorize it.
> 
> [...]

Here is the summary with links:
  - [v12,1/6] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
    https://git.kernel.org/bluetooth/bluetooth-next/c/8c8b8d6d180f
  - [v12,2/6] Bluetooth: L2CAP: Fix deferred LE channels being disconnected once accepted
    https://git.kernel.org/bluetooth/bluetooth-next/c/943c69260f00
  - [v12,3/6] Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
    https://git.kernel.org/bluetooth/bluetooth-next/c/126a10afece0
  - [v12,4/6] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
    https://git.kernel.org/bluetooth/bluetooth-next/c/57c26424ea54
  - [v12,5/6] Bluetooth: L2CAP: Fix accepting channels with insufficient security
    https://git.kernel.org/bluetooth/bluetooth-next/c/7a1a7a5baa1e
  - [v12,6/6] Bluetooth: L2CAP: Don't offer deferred channels before security is met
    https://git.kernel.org/bluetooth/bluetooth-next/c/ef4d2b0ef0f2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


