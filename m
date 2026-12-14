Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270010;
	b=OB1t0QqTRkBo0zBd+wsgrdPh67ji2bE8tvlNX+t1U3Tlb6rOglrgnfAEh1O2vEEEA3uo
	 /yJHKufLjWyNJPDlaJocBJ7atZXRQqBRYWpuRtOb6FOo0wP+FlnTcm5HJm20oHejKdZ2E
	 Xnfsz6I7EU1a2kTyccB1zHWI7UzTBGqj9RZFtGm2uwR0PeakdOqNPVMQnP22q+6Y5q4Kz
	 /qSBFPlJuWayE32rWq1MHjgKXsL3f9trrSjNkjXujTF8OV6EcE2rvD+zhgtz3BLw9lfLr
	 fcdxiwfGpk1iIT8ZAiM3LVR1clIj0PCGC5ndpsAdHtZ4H4e+Gi0DXqzZGti7BE0yglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Slm29coSz0eVBem6zs2FPW4NYxl8cvSLXjnxiJPs+14=;
	b=g4HEomWhau0wy3t4Yu+YOkV156Fa5EkMk/HrPAwwzMMH9RZhzQkwwzUscv0QFN3GZkrG
	 JcMaPRW7PhrkB9RJcCY8VciKg2mLZqq6XsTsdSsvUiJhlQoKfyMMcn4EAZRI4xP21aX+/
	 P8vxkiZt+PSlxsk3Ra8TCmP1jX9xGzi2UIsXE8D6EY7rYlZdF74LfWQBpWmchgm3Nc6tR
	 HNfx8IVpcgW/1VVRyVeUwsf5h2tK78oWaUSdZWpm81bUuRrlAaJrHMec/bWa+lfsHXoEX
	 IHq24bDRQc32/Un19ze1QJnJPeUdh7aSzNF2eO2TOgrCRxDyAk8hMDGvWMyNGIICT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRB1vtXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B35606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRB1vtXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272CB1F01564;
	Mon, 14 Dec 2026 17:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270010;
	bh=Slm29coSz0eVBem6zs2FPW4NYxl8cvSLXjnxiJPs+14=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DRB1vtXf4vstljn3kOTx4oZJ/0QxIhdpDMjNJpqZJnQT7rOrQoY0ScxgEjslbECWf
	 Ba0VJ+pV9nhiIuOCnfvG558q6d+c1/VWrdzlldjZFv8uwxOQaQoeu18EMhKvf/KpDL
	 P1m/2JDZIZUKr0KYRSu5kHTCqn1bGeA5o42VtBT3UGM7Bt9JY7v4ocWnBu9Du4B9b0
	 ednokJSWDVbQ4UaqwIYkEO+LIsMKLdTX1JX2viJhhYGkzDrXY0eYphguEbTZcmv22P
	 Zbz1mB3IwKHz9S8j+ro4A7tEEBYpAjCSyOnDTm92725iUen8lfoAfAiErn0ZCePdwB
	 vEhL6lj4YAW6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA9D38068C5;
	Mon, 14 Dec 2026 17:40:10 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] client: Report waiting for bluetoothd
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179727000866.3080375.9661905687467430991.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 17:40:08 +0000
References: <20261213125649.4cfa909029d2@maclean.co.za>
In-Reply-To: <20261213125649.4cfa909029d2@maclean.co.za>
To: Kyle Maclean <kyle@maclean.co.za>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sun, 13 Dec 2026 12:56:49 +0000 you wrote:
> A non-interactive command such as "bluetoothctl show" waits silently
> while bluetoothd is not running, for example when bluetooth.service's
> ConditionPathIsDirectory=/sys/class/bluetooth is unmet. With an
> explicit --timeout the wait ends with status 1 and no diagnostic.
> 
> If the D-Bus name is still absent after one second, print the existing
> waiting message once on stderr; a normal start connects sooner and
> prints nothing new. If startup times out, report that the daemon did
> not become ready, and drop a waiting message still pending. Restrict
> both diagnostics to non-interactive commands to keep the interactive
> prompt behaviour.
> 
> [...]

Here is the summary with links:
  - [BlueZ] client: Report waiting for bluetoothd
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c1c56a90c0e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


