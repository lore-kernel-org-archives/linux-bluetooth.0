Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142013;
	b=uTH99k6PXPwvNVIpIuPLccTYcUK57GpkH39QFSICEUuViAhMYA2UuZFAcDorpitZcCZn
	 Qnmb9iDuPGEnCOuQat5FDKFNBq4BIxKtTgcRVYw/IO+s1P9cW8opdaQK6v28Pa/wKb2CA
	 UW200oMlzT3PTtMFWiMWVKfQz+HRSEke+gwEUz81r+IA6MtqNcGQT6AZqNIHUI6bO4GVL
	 Q82Ydu5ctHkrqH++15lUnTqhH7iMiX2ifPo8BQ9WmBmnrliuxNmRSveK+EvJiVu61zGd8
	 Em1sqVAxkiikr7T4X2YCSLjubQ6WWlgANJ+k4PtSttP1yuv+QMexg+Yti9NrHgWSH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ad6HS5rsz47wDlDXZkenbZUL8GOgl2xsVy1Ld5rg+lQ=;
	b=tbTHKHqe7sIne80uTS5QItTcvFzfqDC6n5/0Qx6Ue2cXzs4ebrG2+N1d9MRzGagO9WT2
	 b5YiXKtQ9nCd2nkRwQJy6erKw8XjhNlwT1PZelSjVQgXwz1Tq7JFwQ4nLX4hO0nnxKRtJ
	 5cK6CFljGRp3CTCU0+tvH0j6BBmAy56NWOluWUgjH6Q0VqGjA0n0IMtsqwh9o3Flx49AF
	 pH2YlATG9QnP5UJZULU99Xo44jVMWpSO6lPNs0YhFHSnxF8YV2jbcIdWsNktO8OgRwsmE
	 rXnyadFBWJX1bSc2Hfh27WUlYZYnqsNRY5MtFWXFMvPuxK+9L+S4aQUEiTacwGqfYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh72lkUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDB9606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh72lkUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C131F01D88;
	Tue,  1 Dec 2026 16:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142012;
	bh=Ad6HS5rsz47wDlDXZkenbZUL8GOgl2xsVy1Ld5rg+lQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jh72lkUV0wTKDAb7FcfR3ZQBFvLglP/onqWk5eUv04Uv//eTpeoure7R6BTUNKtS/
	 NrKGBnCb2b6wTQ6KdUE4MdGMGXFGszw1Pazn32zuH2cTkq3PI1KK/T6JYMaWSzv6hR
	 FHbxhAtEND4qfXTlLtbRihlexWchYDa17qoCrcbdxY/MgyTHOLN81lMBqvG923qJAp
	 m9/0KJSJZORf30H66Esdieyvz+4eTEoBdEmMYZdAYF2rdQ6pww9k4iGUDblWav/NEJ
	 UJKz7bl6V8AIfczbFlQmFM6QwwDGef3XGa3wMCgx2b5V88eNY/970USwIKBlrPtIQU
	 h4XP+EEdrg6RQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE809380821E;
	Tue,  1 Dec 2026 16:20:12 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] obexd/map: Populate new messages with event data
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179614201124.849110.9279125118328518442.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 16:20:11 +0000
References: <20261126095439.2113609-1-sadiq@sadiqpk.org>
In-Reply-To: <20261126095439.2113609-1-sadiq@sadiqpk.org>
To: Mohammed Sadiq <sadiq@sadiqpk.org>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 26 Nov 2026 15:24:39 +0530 you wrote:
> notifications for new messages shall contain various details which are
> already being parsed by mns.c, but are ignored when creating the message
> object.
> 
> Fill new messages with those details from the notification event received,
> if available.
> 
> [...]

Here is the summary with links:
  - [BlueZ] obexd/map: Populate new messages with event data
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e9873adcb118

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


