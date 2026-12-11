Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007217;
	b=LpcvKKRppQRlCqU1Ol44n/1SAdIlaHTA/S5l/95onn+mo+G9qRrZUTZ+PjTFam/L5yPD
	 IUOZbWhk9fdEeT7BdjKTDh6TpKgQf3uGRQk+ZzeRbLNgYzQzExFUZnM7GPzxTzlekOOdB
	 Z84fleHtpwsYRZQIxfUgHiVUoR6w7hC3hzLb1ToGpfuKTzwOuV74zpQ7eXOGaCUk1g3Rt
	 wRnLJkt8QxrPalXDOQQ8zEwowAWVwD6kku3N1z2e+UWy5q7I3QcJXIL6jRMhn+V6acvmH
	 xZCr9xgxF9g39/qOpcwHJeo9Wu8EqYmTXRRuvUY5+x3mDlq2I0cgL2E4LuJNklZyTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yU95V7EdTz1gyMqR0j0iqPZdrwtayDQuiyex2il1CMM=;
	b=zTPZnvvDMrl7saCDbPkFzAZAEtir58jUTYTPMg0vYQ0wiuSkX877TGu0jnk+QdFxfAz0
	 XoveZq0jQ6c/i5wpX+hsEl3ZCcY+7bHll0QQxGXTrZyXBDcqvDTpboLOA9QbroaT62zJm
	 tgMEeBBXGQ1SMkhdGJyYB++TBrURZUaBHIY8HPjS/wJaQyos4XPo8W24ataWnX4qEatIf
	 MWesSv+6Q+cNfGh2H1ehJMM/Hkva/Ozksciz0rPsopZ+ZfKNnkeHFlUDHgOJnlWqTLXLr
	 13RwuUKpxzQR6hh6Lrzrup5EODzqCim9yFFJR2bM68z/sdQA896EmhSgWsCcOp9rpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eo7Sz/P3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F9F606A680
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eo7Sz/P3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6339A1F01562;
	Fri, 11 Dec 2026 16:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007217;
	bh=yU95V7EdTz1gyMqR0j0iqPZdrwtayDQuiyex2il1CMM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eo7Sz/P31hcMZjTkHqoOM9Ncysc6yGSedpl8GXQep1nP9VPE7JUerlFg3nfiUL5lW
	 52BBWPokv7eSW1P2MyQwvASTqg7EOzhnRQbEsqeDgHxaJqjhC7G0D7u9p5z5nIhwtI
	 OAbCROoBKxHFyOo6Ar+Km/GEawMG4oIdXkKMYBEHO0wqOcPx1iLatOjpFHXudTIas+
	 ugBnkVR4aJnuyp6JLjTg0+faZ4vUw7kYFzw9pyTZ/x7xwYxy5OKvKWUDf/TVoJDqFJ
	 ng7XQEOA98zsxuPLPg2QTQA4ASR4x0VCg649kZRHP2zDvY3a9m8PQbTJEhaxxq85aX
	 cS0kg4gPOl2qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B05391B055;
	Fri, 11 Dec 2026 16:40:17 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2] device: Fix att_connect_cb error on ECONNABORTED
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700721589.797133.1839158874484872342.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:15 +0000
References: <b08c535ceafc4ac8a887a0381a8e3ce1.1428210@126.com>
In-Reply-To: <b08c535ceafc4ac8a887a0381a8e3ce1.1428210@126.com>
To: Xiao Yao <xiaokeqinhealth@126.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 11 Dec 2026 09:28:11 +0800 you wrote:
> From: Xiao Yao <xiaoyao@rock-chips.com>
> 
> In att_connect_cb(), err is initialized to 0. When a pending LE ATT
> connection is aborted locally with (BT_IO_ERROR, ECONNABORTED), the
> early "goto done;" skips setting err = -ECONNABORTED.
> 
> Reaching done: with err == 0 causes Device1.Connect to return success
> instead of le-connection-abort-by-local, erroneously invokes
> device_browse_gatt(), skips btd_bearer_connected() (leaving
> Bearer.LE1.Connect without a reply), and skips device->bonding cleanup.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2] device: Fix att_connect_cb error on ECONNABORTED
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e10be2ee2f63

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


