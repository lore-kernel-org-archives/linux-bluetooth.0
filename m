Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630015;
	b=RS0j0fwcscwShZ6PJ7e1vFt/4lifSwUv7QXkxKNuqn4um335UIi15czJ0IDBxyt/O4hE
	 ueTJg40pVHvbORgIeZSFahAEmKBpc3LFREFrR1so9M71HgX3yHP8WvzbQK2ie3wesPOZD
	 X6lus6I47AFKWE/MLg4E1fs/UuuHrWBqdE3tAxrE6FbYgQhFg9U2LJUAuEB0FrCQBXdXO
	 h/kwX7puijHMnL+F5ROPfYPt+gHUVVO11hSJ8wFEzd4eaI6JuS7zlPHvwRvYV3mtbNF49
	 b/eVkWRavpstD/wuXFmoqw9w08SsSrxDVpcY/OTEehs9050czJSE5xjNIl6r77uIOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KU0TOhlmf1Ls6I+toL+TenqtE031+ULTGOERHp97dlc=;
	b=ANkl3lDko6su2Aof2f9oSx6Hi5hGD+pjklo4SJRz+z13LTGCqmMpxsv/BFKbyDz8jVIy
	 pU13JlNOt5b+wtJnwLxd4PLlVlIvmwB7NJWScKdXyA0jdMhPyZ3ggYPTM4MHhV1VE/Nut
	 C+q1HR+KPjQBp/s1BUUctUI3Z8ZN9aV7iUZOfHfeUuOvesGdXst+fzAX76k64G3jH+ft3
	 0BSKxrju4ZcvnRDC5DfFtius8zNOm4iXcOU0qk/wbu/h//FMo8F6HYYL/k5bIvpp8vhxZ
	 tmnAex1HIvlOYPrzVq0HErURynt4/Bg3PNN3U0GgQVvN9kDQwW0PFuf6dqzcv4CwFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iha91hk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6413606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 21:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iha91hk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BCC1F000D9;
	Fri, 18 Dec 2026 21:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630014;
	bh=KU0TOhlmf1Ls6I+toL+TenqtE031+ULTGOERHp97dlc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iha91hk+kEElQt/sfGPUxORKaVGE94j8IIi82+zempa51Z3txb931COV/m6YW2EfK
	 rfONwxC/azhl+zHbz1yL1gfbdbYtF//AyCtmr5u/ckwjNqwpQ/uVGoNiW9ZGFcphf5
	 7oOgVxVTWjXO/qLlQaweEr7M1/0jEv91ZuMY2zClnxmcKgOmt4bfqZ1LMBDC2yRtYH
	 9LCuF4rWdkFFZOgpltCxW8Eto8/Hwhopn4seVZ2zZm7R0pVwaaUeiUVZqJPXUHKSRV
	 +pdi2U8OQ6vkVAc6+tbJl4eDlmSaUXMTUyQFDZFllb5jbKhXHINWEiy8LqFVTqBWmz
	 BPsFxUMydhhrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC3B392ED58;
	Fri, 18 Dec 2026 21:40:14 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] device: Don't remove storage of merged duplicate
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179763001296.1970512.13214006761026613602.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:12 +0000
References: <20261218090859.369567-1-pqzmggg@gmail.com>
In-Reply-To: <20261218090859.369567-1-pqzmggg@gmail.com>
To: dean lee <pqzmggg@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 18:08:59 +0900 you wrote:
> From: dean <pqzmggg@gmail.com>
> 
> A device first discovered over BR/EDR and then over LE with a resolvable
> private address has two device objects until its IRK is distributed and
> new_irk_callback() merges them. The merge does not free the duplicate:
> it keeps its BR/EDR link and, when it is temporary, its disappear timer.
> 
> [...]

Here is the summary with links:
  - [BlueZ] device: Don't remove storage of merged duplicate
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=5a8343814ded

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


