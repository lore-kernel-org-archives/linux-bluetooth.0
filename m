Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142011;
	b=So21v3GWRhpB5HS/Or5ZnDeWuMpXpw4Q3H3W9vLwGDIEZyT+HymcqVsRtNlda/U5J16H
	 q8BwbOwQwU08Td9BXiaPqJag4j3Jb95/i7J+BZGfxs9IEMW7on8erlNkQzrOqFd20ohEj
	 nYm0mslZYfVA09gAP6kDAGMYYChPZ5EQuXt8myoZ2h1iQvEL/yo1bs8z2/jvchp0MwQgR
	 vRp2FHffBApbrGolHl/eXR4WdxSPhuGaYI02LxNJcW5leJYdVPuZC4TUi3jyxSNmts8sJ
	 4wiqjkJcfmGQIl/wHEnfH3LpjfC4ex1dMgj/CRnJRG9UAq9HcRBARQUMQfhnNxE9xhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ag1GBjTd3JP74taVKclULAdpLRSJs6+4/0whQd3Riyc=;
	b=uRdb4HAOpb4TqjBqJJg8mG0n1NYPDPnZt/15Z4yu/dtNVTX5taOgxp6TC3WIKjwIDR5f
	 kZvctw6h5MP4M8uYduN1BF/IINxQauH93viLQlnyLfQXzM00qi4UYmpnv2w2xGQlBxW9T
	 DWf/gJn0gWeRF0ZWXSBfj4zIGUNreZYBnmORzLR8xqlwx6CqnGf/LscjCtwgXHWgb3Ix1
	 kpbMJ/6aERiVVCHxKldM8devkw6JTNmp5rlLIcrwZTy1AIwWF/NjeYNmgWro0kZNtbL+A
	 QLQLhfpL75D+W6GToAg0TfPCjwwTgD3nYbfKrABIWKyTrfmRcjbUhH5KDIPhHyV5bzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cyheuF/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DA5606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyheuF/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84ED1F01D8E;
	Tue,  1 Dec 2026 16:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142009;
	bh=ag1GBjTd3JP74taVKclULAdpLRSJs6+4/0whQd3Riyc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cyheuF/mJdGiFkSbFYFgWkCuorTFj0yYY0+dzLAeIdNRcqwSFgfbJ4WOeQZCBomGC
	 JiNcypi0odjSlzQRHEVOSSRIL1RpxUu3Y4bPL5v5FaO/rCUH3WdEUEhAjJvFqEi8DG
	 UYt3bHwY1lOzjiYKgMLabLmpSjfhA8XodeHJGRhbLfo7ESkqjZbqn30Nc/fko5Sn9r
	 ht8zHczukr0oVXiMnL+fWlHwAhXYBlkVlucufB/5R1HxpYCh/i5ohGgC5e8g9ayUGK
	 LZpf82RcZoAp0A8N+WgDHkQhRPY8J6U0tPBJVf3bNGemQ4ezcqHTJiRzwXvNeQnnET
	 HN5ykuT2eSxMQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7AF380821E;
	Tue,  1 Dec 2026 16:20:09 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] obexd: Request the bus name after initialisation
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179614200824.849110.569372516464889101.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 16:20:08 +0000
References: <20261125105555.3165000-1-chris.bainbridge@canonical.com>
In-Reply-To: <20261125105555.3165000-1-chris.bainbridge@canonical.com>
To: Chris Bainbridge <chris.bainbridge@canonical.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 25 Nov 2026 10:55:55 +0000 you wrote:
> obexd requests the well-known name org.bluez.obex in manager_init(),
> which runs before plugin_init(), obex_server_init() and
> client_manager_init(). Some of them perform blocking D-Bus round
> trips: the ebook phonebook backend activates Evolution Data Server
> (e_source_registry_new_sync() and e_book_client_connect_sync()) and the
> bluetooth plugin connects to the system bus. Until the main loop runs
> obexd dispatches no messages, so the name is visible but the daemon
> cannot answer during the whole init window.
> 
> [...]

Here is the summary with links:
  - [BlueZ] obexd: Request the bus name after initialisation
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ca8a00a9d40a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


