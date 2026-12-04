Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400610;
	b=rKDk1G4nuntVU3eOzbVJCTb1j7n6knXjn4hub/tiz/APHiDIk3b6xulztNzkUGPcQf/g
	 sQBmXOV+1VigUVH4HuCtzmg/2TZhQjgTL9hOk79LBNwm4wRNH6iLS+UVs9M2G2MAzDWEO
	 ym6d6wIiHx6yPsDq7BVj8acNVCO/rpP3KfPYKU11VP0f7Cval9dPGGsj6JAkDtBA+ptbs
	 rXvkCZLLBIodGVnGNxKw+8UknC65+f/ynU4VnhTFL7LqGLmK43EvkRVwEBYjPIur5PKLc
	 bfWoVBkTnyJE8QN0I2/oINFF0op99nPvTJiuyYvlhnMfr8wIUXoK+l0lOxVlBcJYnxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5tcv9vnZBlnlJlD3Tw/C4a1FjhmtSe+6NrovZuLuiQo=;
	b=fLQGMz2l1G6L+PhzXSH3/9YeEeKOnr2Qts4h1KbfzU8Yi8Hw16Mp5yNajTVVCmI1uKYS
	 Nf2hTwEPq5BItWcaG6bKVcDNLUjommbV/GQzurrq0dd6sz7uzdOwwbe9ORSNaiqd08K0N
	 6pZow/UN3cOI3qabgG0qQy20F3J7h+Fk79LZyi/kC1fJVxQbbENYpH9c+mfg42zFT6eQl
	 o+FA3ltVXJGJGCn6bxdhsbmIMeaybXjqjHtj0xIEManeIviNE//4f9rUnPuUVT8uNd215
	 ZaqdEgWQE8AlpbELqh1ee0SRJshWAxJebWdL8vyFl2fdyqECnyTj4zHMzHJTgG0Xfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTluax5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7843F606A335;
	Fri,  4 Dec 2026 16:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTluax5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274E41F000C2;
	Fri,  4 Dec 2026 16:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400610;
	bh=5tcv9vnZBlnlJlD3Tw/C4a1FjhmtSe+6NrovZuLuiQo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KTluax5H2nmfIqps8/v9zjJrC7zk7V/8wcXp9OhADrXKAC8Dgyr1hGYlqdybWVctu
	 Xw6C2UVljE4iqo3fKRina6bqfP9vGodoCwt0MDOWELa8AifXrSIIo1JHM8oOqzCarl
	 do6CaCJEV/pprV+pYaaHTMotGEiR3KmJr88v4NaC0gNABHbO9P+Sk2YbyFfZJZKJQ4
	 4J4kP+LVwWbnHrQJv1f+XEkdhHmu6TFQL4iO7TYWwvBa7brvP5kchWZXIWK399yjQK
	 Dzo3T7ri8p0nn5wJyLFuvmZMMbRmPMotYm4c68XSe4i/hDefiIXeDVl2LRXQ0xWeR0
	 8Ju2BuuhnD6MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9B23808236;
	Fri,  4 Dec 2026 16:10:10 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: hci_conn: Don't leak hci_conn when
 dequeuing
 its create command
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179640060865.1250723.9288427602692734170.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:10:08 +0000
References: <20261201065927.1189739-1-zhouer@gmail.com>
In-Reply-To: <20261201065927.1189739-1-zhouer@gmail.com>
To: Enjan Chou <zhouer@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org,
 luiz.dentz@gmail.com, oss@fourdim.xyz, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  1 Dec 2026 01:59:27 -0500 you wrote:
> When hci_cancel_connect_sync() dequeues a create connection command,
> hci_abort_conn() returns without queuing abort_conn_sync(). Nothing else
> cleans up the hci_conn, so it is left behind with abort_reason set and
> can no longer be aborted.
> 
> If an LE connection made through L2CAP is left like this, the next
> create command for it connects in the controller, but
> hci_conn_set_handle() refuses the handle because abort_reason is set.
> The hci_conn then stays in BT_CONNECT and blocks all other LE connection
> attempts until the adapter is powered off.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command
    https://git.kernel.org/bluetooth/bluetooth-next/c/2e9a9a7bfe4f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


