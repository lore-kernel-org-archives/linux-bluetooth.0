Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401206;
	b=vNJMaxl/ybGTXSuMz29XvKLuHYqC31W5eggb7Sv5WkyCiDcxtHwpd0inHfmbl9h07Faf
	 K1iSKcLk8bNrtZIGUFl9KTVSBAJWTYs7yUA+8Yu3a6R+y8UcSot6VRrErboqVUGS0gqls
	 iVyDLYF99e6XMi0rLG76iHXpCyI39CCGUGZqVeRf29FU0W4lxp/hQNkJAl86YZbLq2+Ig
	 kMthdpakf8MpZLXuDsoCmTOkB+9aFD5Ip08rfvYC9JpE2mJK+b3LWeYqGEms3DUxAbrs4
	 QDMy8AZqyRL1yYsu4FKYoka+EeghxXYE24SaVa8mFkPjVn0pmAyzu4Q7e3f2p2yuX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=msY6NvTCyKdP7pCBxavu5p/XmOFKsJ+8TNi93esYfOU=;
	b=snvwX0IvMWqSV45nsuPEoutCHkfraoQD6KnjDY60u/oLv9i1QSZmsWm83hg+PMu27cN5
	 2rDM9UxWgYbNmWn7zmndYgrogkG4i79UIiYYWsh29kjc9bNl0MKDw4kIXdhtmI4YKY3ax
	 NNMBF6TCikmbU/Pg+jXdrhpjsuhCHBqH0irKXWrZaJqGhM6UW98E3NpKZiXfiq6/iMh8R
	 SswDBuygsGR9HvcGwz6BkzOM6GwPc0vRenC+wc7UfKVgg7EQAH035J4qG5q3ww1tON69d
	 iS8HnOz/fniONCi4+cKm4aBQ3jUo3p8fkfWghxq/5gFPnKDqOHGVWfGbnG80v0aMpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG420PfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60A1606A322;
	Fri,  4 Dec 2026 16:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG420PfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679351F000CE;
	Fri,  4 Dec 2026 16:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401206;
	bh=msY6NvTCyKdP7pCBxavu5p/XmOFKsJ+8TNi93esYfOU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DG420PfAQsb6PmgytX3RZ8P9UeGa0l97Lu8/fbOMelGEZlJfPxXJqG+iKR/d1kDfa
	 VoSyLGdqbqHu8shC8yl7X/Olg7k3dnCAbqnkn3fniL/8Vf/sHq/xv5wYTBejXzgpls
	 YLH81Pa15TZSXK+0xBdu8Re0Bg9E5zpPUiBZRvM18NQbRGP3UnPIsRghSCMYrI21Gh
	 qRixNSXrk208nwdItCQrSG85R9TOrKWd7bzZdFfaX4NsgiNkp7wn8GoI1w70W82dW8
	 7CKlQ1sdZ2qkOLO8rgy0t8fzCa1EMhRqTTVfrDLdqkbbELxKBhLfLPWg6V1crk621h
	 BVfwHDui0TOeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C873808236;
	Fri,  4 Dec 2026 16:20:06 +0000 (UTC)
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
Subject: Re: [PATCH 0/2] Bluetooth: 6lowpan: fix netdev teardown UAF and
 registration rollback GPF
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179640120515.1256076.15826189904661657971.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:20:05 +0000
References: <20261130102854.1553-1-luob87709@gmail.com>
In-Reply-To: <20261130102854.1553-1-luob87709@gmail.com>
To: Bin Luo (University of Electronic Science and Technology of China)
 <luob87709@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 18:28:52 +0800 you wrote:
> This 2-patch series fixes two lifetime bugs in Bluetooth 6LoWPAN
> (net/bluetooth/6lowpan.c) discovered by static call-chain audit and
> reproduced live under QEMU (x86_64, KASAN + LOCKDEP, 4 vCPUs) using only
> mainline hci_vhci (/dev/vhci) with zero kernel modifications:
> 
> 1. Patch 1 fixes a double list_del_rcu() general protection fault in
>    setup_netdev(): publishing (*dev)->list on bt_6lowpan_devices before
>    lowpan_register_netdev() causes device_event(NETDEV_UNREGISTER) to
>    unlink the entry on rollback (for example after an addrconf_notify /
>    snmp6_register_dev failure), after which setup_netdev()'s error path
>    calls list_del_rcu() a second time and faults on LIST_POISON2
>    (0xdead000000000122).
> 
> [...]

Here is the summary with links:
  - [1/2] Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
    https://git.kernel.org/bluetooth/bluetooth-next/c/ebdf7346596b
  - [2/2] Bluetooth: 6lowpan: unlink closing device and protect RCU lookups
    https://git.kernel.org/bluetooth/bluetooth-next/c/b8897792d795

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


