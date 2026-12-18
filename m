Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630017;
	b=XAVGxYZGqk2bNrvZ6tU23GC1q5GsGPkpuvzpQR3ubthZru1NHVpJUePEVjXZrVgT/WSY
	 mtEyoQ0HOmuOz+Frk7fQsGnZH+xw3nuAv1obi2WVcvKwX3qZAOn2WBrcr5HdBLbtlDkLL
	 4B8r4CJSZjZ8aWrcKcDXrmih90n/yJvbwB2jo6zLkF/IZrn1vs/oIkNyWGe6hCdAxg4Lg
	 grjQiyFZK6eFqn0czUMeeGJihNsmNVPsbfBJrtCJgsFEXAMI1R40qBX6DQ2da0ENj1PKs
	 9wwxExiBH3ZC7ioPXxQI8VYiYe32j9l+giRUOaCoJ4xKY9lJ261f5XYyzIfChhfuvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UXuGzXePkH7QlJHOtcjm298tALvc0Zn4mogX5asmeCo=;
	b=AtkJLbqbk4CClVDBEc8ymJ3bO/DTXkx9aEPDsiDdADuqaPsqqEqX7ss8Yj7cYFtbeqYE
	 dpRgXzWq2mr9N8SFYFLAklbpuiT9Z1iEwVmAzWlZwAgMZjwIxKXfBju2j+00GTlhXqNlp
	 ADpWcYLm5OIGjX1v+e3FfmMrinRmxwjSUGdgiCNfjpUMn6T7KwpfJKeSC2vgLLJ7cNYvJ
	 54Xab5E+D/tunjYFEaugjZz2XGg8YqOMw721DCIxngC1HXeS4WXqCy/X9D8qVR+MYciPP
	 9UJQWtrByVWdqhx0oXWOEk1lZXu8QZPnWRdZvpyojCg0DuI/F6u7cxpF1QGIpVbuFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqUfwJOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6852606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 21:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqUfwJOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1001F000D9;
	Fri, 18 Dec 2026 21:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630017;
	bh=UXuGzXePkH7QlJHOtcjm298tALvc0Zn4mogX5asmeCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DqUfwJOeoYOpxKIGHXD0zCbwiPBZSLCJueiva0Mw13NnYEq1cb60RD0l4ov5aPKz7
	 +Cyrjo8l6kR22lSOADy3RbpXq7PRt4nxc5aWxDyGYeTQ4EfRJkvFekCDk+LdbA1etH
	 r8shRjvgLvbvje55Lup32vdassXcJKuXxTSHqJV6nEobFIdh5CRDMSOVt35plSpfVY
	 NsI6P0m1AllipE3T4aw6J3bm9yF/rBjykSUG7dDXp2BfMBuWcvv7AvjifIdHZ81pGG
	 7xykQ0emclwWJjoxWykuEvyErZ8IA+kvEH850TwMtV/JIE6NlDOEPKzZM3g/xO9fP7
	 QzI1aoYSamnAw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC5C392ED58;
	Fri, 18 Dec 2026 21:40:17 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 0/3] avrcp: Target fixes seen with a car
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179763001599.1970512.1489803784906279862.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:15 +0000
References: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
In-Reply-To: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
To: =?utf-8?q?Asbj=C3=B8rn_Enge_=3Casbjorn=40hanafjedle=2Enet=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 08:35:16 +0100 you wrote:
> Two fixes in the AVRCP target role, found while a car (Tesla) would not
> show what a Linux phone played, and a check the review of v1 asked for.
> 
> The car sends SetAddressedPlayer for the player that is addressed
> already, and BlueZ then completed every player specific notification
> with Addressed Player Changed; the car never registered for track
> changes again. And SetBrowsedPlayer got a General Reject, where the
> specification has a response for players that cannot be browsed.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/3] avrcp: Reject browsing PDUs shorter than their length says
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=624e7eac91d3
  - [BlueZ,v2,2/3] avrcp: Keep notifications when the addressed player stays the same
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=59e2f71974c4
  - [BlueZ,v2,3/3] avrcp: Answer SetBrowsedPlayer in the target
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=eb804e1c13b6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


