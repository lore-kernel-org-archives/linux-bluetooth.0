Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241009;
	b=ynh67H/ZtrlQDdSi6O2+RFoKbMmZU7x0FfKh0/6XGM1A2K8wtL8y8u+P78o2YGmIFRFc
	 NCTudAsv3dR0EWzgjYDZxp9WBu28+UdN0luD+mKt07ftnI9u/Z8gO+2pXHEhEuuMYJJYE
	 C6xZmhrenUXqMiG367eelgoATInpjP9TGCReL8cQZ9r3hOcDauCd3rf7dYFRpWSW9LEiX
	 fBoTt13zjPWLKeG/w6ZD7OI+l5VnpuN66WCrDgReb/Yzac8geAWxlz97H435x3V0fbjPw
	 gNtTd0KfpxWUENrvXPzF2+4Rx+IY0QwQzrG0p64aSV0iYNxy0fQDS9mMyuNSKV/RazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tRWLkn8d2AfMjgC9MYFTQV15uj/fqupCyNOUYOS/leY=;
	b=CLz4n3xGd0u+/vRzYRom1qiGfJT5KUQJFSYU0U+i8zNEi1holTComRFvQ8IZ65svHq9l
	 BBXkq0Ne3ZaZpNcbqZeRNI6XaMN27a8ImnTebcnRvb3sgzahMUb/E1Ak34oMF+8iyi9AH
	 WBcV2bCOAAvC86gSSFSIsQOCP/TBN1t8Fz7BikKCNqxUvvasatnGAc1T9X9VEDLcNrXts
	 PhzVIFBH4ldCY3YqKr+J76yNZ8uWS0WDoVkHyj1jiqQohbJsQldMcezOR2LKDTTcWbRKx
	 UhRM4q+2dJwINjhOxK5L/7wBcSK4ZzRQghBwg1V32y6SP+CrbhB4haiJFxkfjmYPywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QIz/jQNB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9D4606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 19:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIz/jQNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A36E1F000C1;
	Wed,  2 Dec 2026 19:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241009;
	bh=tRWLkn8d2AfMjgC9MYFTQV15uj/fqupCyNOUYOS/leY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QIz/jQNBwiURWjtYVE32N2IrV2LzpjqkWvR2JqiD2+kQGmv3JoRrHOL/e4LicTIxX
	 qlIT/DzdrMB+jxDD1ALY3X/xVc27CjAuXbOBTmK1tHomzmEgNoXf2CXgP1KCHh+5ss
	 yNiTzd+34pBBV84CtJM8hxJhBT31bpfCBCSAz6GwOf7oFKxvFzQzr0zfSNXxFJkbpL
	 xpTZoL5APwDjtcB5tWBK9a2HbXKCsBDj4HhnkfuCugenu0PNC2vZ9mBG1y9kKKw3HE
	 wDCzd1O2OxIeApskALSaZ/BEWc0TcNIcHPnOH29fcTAwbFPV9AjrsRJI/cZu9/246J
	 4L4aANBQaktPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716783808236;
	Wed,  2 Dec 2026 19:50:09 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v4 0/6] Add tests for security of deferred setup
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179624100799.2151521.7369975226277546058.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 19:50:07 +0000
References: <20261125211200.1955466-1-luiz.dentz@gmail.com>
In-Reply-To: <20261125211200.1955466-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 25 Nov 2026 16:11:54 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> This adds tests for listeners using BT_DEFER_SETUP when the security
> of the link changes, or is still pending, while a connection waits to be
> authorized, along with the emulator helpers they need.
> 
> The following tests depend on the kernel series "[PATCH v7 0/4]
> L2CAP: Fix channels being established with insufficient security" and
> fail without it:
> 
> [...]

Here is the summary with links:
  - [BlueZ,v4,1/6] emulator/bthost: Add helpers to test security of deferred setup
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a9f6192fe6d8
  - [BlueZ,v4,2/6] emulator/btdev: Add btdev_set_link_key_type
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=147987413e6d
  - [BlueZ,v4,3/6] l2cap-tester: Add tests for security of deferred setup
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=eaa053071b46
  - [BlueZ,v4,4/6] rfcomm-tester: Add tests for deferred setup
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c76a07d8b1cb
  - [BlueZ,v4,5/6] l2cap-tester: Set IO capability in Client SSP - Success 2
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a4683a189cbe
  - [BlueZ,v4,6/6] l2cap-tester: Add tests for partially accepting Ext-Flowctl requests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7faaa2bc5807

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


