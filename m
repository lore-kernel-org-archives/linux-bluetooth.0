Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749213;
	b=Yn1wjPTYJ7BnKU10/s1nduNXQDvfberKPGNqraCZrpxblEKmQG2FvsaVF7G+vAOOcc4P
	 qFSfc2xbzhG4Scwim4BQCQ2DxJIZG/F9ZBkJENWqlh8Dul9GGuJAGo7M4nK0kDOccomnO
	 8A9hnH32VLT3dmyAWbG97lbZKUtCGYK9oqfbANnYr0oI0RFjCpZ0DrrpRrVEylR9NafwM
	 /94z1lJpwjEvIZOXYeg6VXw8I55s2ItAVJX0fWV/OyYgCNNq35pi0BXU3uy37Hnz/NHsC
	 9ei1idQUwhqJ5hV5Xg+Zw92FnV6ypuhYngmTyT2VA8t1YBOhCC1jxec0XyX9e+AWRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cGTFgxOfFSITp+sZcNl5TjODeBQ/9yyzt1laR8Dy0Ec=;
	b=LhM4KhxwBPfhTAkbIK54aekL9TNY2HPp+xcJEg/s5HTm1TaA1x2nW5/AImX6Y/Uv1XKU
	 qYr4QM7I2NgVrWNyAw2V9nMOvpHtt9DA4fFU6kqqr70DTgFOMecXd5US09o7CG/MWObB/
	 MWgVlg2mZGeWRTRRqE5B0sByw1c6vAeVpNaVHsmW0qr0zh9B7ltKpsWgYDyJCgb2metme
	 Thr8ZRti2KGXNeaCo0kE5ItYn34MCC1flMBke85sU5ET88F67N17xSOjJcUYPzrY+VdGx
	 9pQVsOKvDlHg5sg+nGFOv8xuppjqt0lWgffHnLlYJFdU5VfQ9bzSEax63LES/R+TUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Egm4Hxf3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D36D606A339;
	Tue,  8 Dec 2026 17:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Egm4Hxf3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286031F00A07;
	Tue,  8 Dec 2026 17:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749213;
	bh=cGTFgxOfFSITp+sZcNl5TjODeBQ/9yyzt1laR8Dy0Ec=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Egm4Hxf3ddlU9VPU3nK7/NKiSnvu8F2QjV69uEAc0tSv8UzJJ2VbCUlKElwJfXEML
	 PSTirTVsTexPSZYXf6imq42FvRNTjL9xjZqBcOfPrHcJUKq1HohXMo9vTX0isv0Txs
	 Ix651mcie+JzRD1ny+HAXsAO5JpWetxx5rugeV/myCU7SyrC1xoBjLODrfD1HaPsDb
	 dJco/DtrFUuOJLU7A+IMMfUl7Ou9d3YCizAePG1pINY7t8nyr6tfTTK35DlTrpbnxu
	 OYcDjjOSaqEgOrjuwwDnH2PMzTfX3DM7BFsCLqvS6Y8mxU+ivwrIF88Rl51eewh2qb
	 A73ueMW/Omp8g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D53808236;
	Tue,  8 Dec 2026 17:00:13 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: L2CAP: Fix remote removal of fixed channels
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674921165.1324336.17102012248807928426.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:11 +0000
References: <20261208091648.26753-1-enderaoelyther@gmail.com>
In-Reply-To: <20261208091648.26753-1-enderaoelyther@gmail.com>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, johan.hedberg@gmail.com,
 howardchung@google.com, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 17:16:48 +0800 you wrote:
> l2cap_disconnect_req(), l2cap_config_req(), l2cap_config_rsp() and
> l2cap_le_credits() look up the channel named by a CID among all
> channels of the connection, fixed channels included, and disconnect it
> on a Disconnection Request, a failed configuration or a credit
> overflow.
> 
> Fixed channels are set up with the link, not by a connection request,
> and are not automatically set up again after removal. Without the LE
> SMP channel, smp_conn_security() can return 1 as if the requested security
> level were met: locally initiated channels can proceed without
> encryption or authentication, and Pair Device can report success
> without pairing. Removing the ATT channel closes its socket, and
> removing the BR/EDR SMP channel stops cross-transport key derivation.
> 
> [...]

Here is the summary with links:
  - Bluetooth: L2CAP: Fix remote removal of fixed channels
    https://git.kernel.org/bluetooth/bluetooth-next/c/1d237594d85b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


