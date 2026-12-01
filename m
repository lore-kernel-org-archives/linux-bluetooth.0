Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142609;
	b=D5g7ceF11lM1drAiig0602hrKtluoWAMXBw7VHOEDTtslj4hyoJzzbEWAsyLXaXtD9o8
	 JSKFW1zee+5KpFKOZkEQyh2Az0X90vdnnuO2TKeEK5gjbwjRPNiME0YJbC/680M8arS+X
	 sdP3oO8J113NUHV5aYH3n1oCyzqE+SqMmd9kx2FJrJ3b+gIdBLH5K2N+yW0EXxG1uM2Ho
	 STPS9THVk+/5biRpvTkGKE2kak+2x8TSgvjXJxNZR8ECJZ3n0FN7F9oJWTf/cIvI5M6TX
	 HP2CZ4xdJayN+20VLb4OOeD0bo9KZ+qLwyOFYS5M5fS+zdhleIgwqkBTnnNDHVyFktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GYVn1AyDRGoCRjaCcM1u+yAVFkaenFGB2bhMlJF4sMo=;
	b=W28yPOaodH6wnJrQ+MLwyDAupMQe2UtcD6xpSNR5eLOTiUlYqHR+zIfwKwM2dhVVVWBN
	 yOWvYa6dx3Ay8z8B4madsy26DTzS9qefH3Nk+1CXnCN9Dg6ESCuy+bpvdPuYZ1xRiG4sX
	 cLCOY7ElQYlQEdN278ZqgXW93kWo4MUNSMGHqCL8OofHfzqDzfZOihDxnh1fJOF7V47L9
	 YdSHGGGBmhx54f80XrIvqCBYRDA2besfi5xLJ6YXACrcmSgLYMwhYNl7LG3E125kTNWSz
	 JycRxXDBGvzyHrdvkKmLfufPH06LF3CCxh7zXhVwyQFyjkWNlHRN71Mw9SjCFwPJidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9fX16Ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F68606A33D
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9fX16Ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CFD91F000C1;
	Tue,  1 Dec 2026 16:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142608;
	bh=GYVn1AyDRGoCRjaCcM1u+yAVFkaenFGB2bhMlJF4sMo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b9fX16RuNLhrAZf1og6HSokqjNGAtGK5qerXx3bAX4EbCs99r6z8Sp/aJ8CyXHN3d
	 jGZop8BxRupSJebVsR8F/0K1fFzokTbBBI8mMAMMKk/v3+SlTRUQ/Z/F5mFSmyxn5j
	 eqTLS4rTrz0TbklBHEz1lk5hieq2NnwNko551Ly8mdz4IorD7DeKKqDAQSzrq82COg
	 gPWxwa7eO1selCYWaooB6X1jXujhNoGubVqrKD5HMkxy4FewNpYtNYMh67FYgnrhs6
	 ASG0b+fq5MN3nkqczsDL382TZ+AEwlXYh0+TWcpdjk6TOEngkA8xD66fuA/U0juPS0
	 ozM1ZgpJVTYMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346EF380821E;
	Tue,  1 Dec 2026 16:30:08 +0000 (UTC)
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
Subject: Re: [RFC PATCH BlueZ v6 0/4] asha: Notify connection interval changes
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179614260674.858264.5102212823908119707.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 16:30:06 +0000
References: <cover.1795648818.git.cochcoder@proton.me>
In-Reply-To: <cover.1795648818.git.cochcoder@proton.me>
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 25 Nov 2026 23:27:05 +0000 you wrote:
> Report observed connection intervals to attached hearing aids.
> 
> Apply patches 1-4 in order: set lifetime fix, shared STATUS helper,
> profile observer, then tests. No out-of-tree dependency is required.
> 
> Changes since v5, addressing Copilot's review highlighted by Luiz:
> - Recreate the set queue when an attached aid completes START after the
>   only registered aid resets or is freed. Fold the fix into patch 1.
> - Define _GNU_SOURCE before system headers in the observer test so older
>   glibc headers declare asprintf. Fold the fix into patch 4.
> - Cover successful START after reset/free of the only registered peer,
>   in both directions, followed by reattachment and peer-state checks.
> - Rebase onto BlueZ 79162c1089110c896cb48118c3f7eb0db1fa0f2b.
> 
> [...]

Here is the summary with links:
  - [RFC,BlueZ,v6,1/4] shared/asha: Unregister set members by object
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e7570aec8dae
  - [RFC,BlueZ,v6,2/4] asha: Add connection interval STATUS helper
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=acd01e5d5e62
  - [RFC,BlueZ,v6,3/4] asha: Notify observed connection intervals
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=353011d828a7
  - [RFC,BlueZ,v6,4/4] unit: Test ASHA connection interval notifications
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=89e681f5a223

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


