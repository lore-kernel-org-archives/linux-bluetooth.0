Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416809;
	b=1w9Qb/h4yCcScpzBGHpU8D/ZyjL6z7mv2lqOwrIxtlwOXwHDgBSkyojdoEAgiVTaOK3w
	 XNFcYcEGJBJZp8jUnK4N4p7qpmQob0St8Pf0txWfnQ+YPBIFKTNnu9jwmkGpIktTb8jnc
	 0CtJJY2HJzcp4jUnmxzBAm33f0xoRGTbYO2ew1oJ8Ro1bkC/UuG8RUUzN10M4eoth5G8a
	 m5m92L2JRVxf8gr2wcZpYQ73Ou2e3bUxesi2gDJwCl7/bb/He7V+NDBxtieoFlyv/KKtQ
	 Z7m3AM2/OsfuBdbRnwrw7u1ED+tJJsBWJxx8+DJjTwlhSe1S0DG2S0XRk4igqojsIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LR/mOXevRsbqXkth8khufpUXTo6uQD2ZwJnzmemDLEk=;
	b=xCTkD4FNC+X1ZGs8EBhcoJhQfZoIiQGgrgtLdB2bsJiVKgA3lHZn423B1FnN5k2Lezx/
	 8SJ95Jb6kV1a6Uvx4FXnAljHyUYwnjMd6LdxPbRl6yvZHkuA16LIs5A6Fvbu+tBQ5MqWr
	 oTHaCh2EdMqCmGB+ubASonP6QK+SAmfsLeOxsrEX0mN6WJitzOjmXrZiJf8e+iUBTzDo+
	 c33EqIvlUXs4f+4Pvw+1NW4sYgB5b3rCgxYvMqRBVUQLWuY105uhrgYPQSA4+WnvKaH6E
	 KIIwYUIYHJDG3PUUyxzwELLwNZF2u76vzyIlhZU8Ha7qeIKcQZnxCh1XD7Iquf6cR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6OKkFvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498AA606A339;
	Fri,  4 Dec 2026 20:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6OKkFvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA0A1F0093B;
	Fri,  4 Dec 2026 20:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416808;
	bh=LR/mOXevRsbqXkth8khufpUXTo6uQD2ZwJnzmemDLEk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=m6OKkFvQ3OP6pKSqwrEiKXbKXHwVvCYSFiYIyo6fES5TwmaLEKdmFdSQ9eBVmfb8l
	 nmNPLZJpYC1OealhDGw8YF8E6EO9/uohvTcaoKHElA/1nam3iIV0sBQyOTQowvYHBe
	 /yXIYTvTGXsn8iOOX4NlyQXk/N8SaTPQAuo7tLuDoguGVBV1Z6zxvkIncLtgW6vyT/
	 Z6D/BqFokQSJJfqSOAubYJexj3a091CGebRJgRiTJDY3XzfvxO27dKD1DdBixOahtd
	 8zs5MOgWrt4qIus2NtY7iNtppjNopOjHiS7UiUjNSYNuaYfJqb+Qdc+jfQthrkAcRt
	 8P3Jhvn3IBLlQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C5F3808236;
	Fri,  4 Dec 2026 20:40:08 +0000 (UTC)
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
Subject: Re: [PATCH v1] Bluetooth: btintel_pcie: Rename yoyo enable flag to
 ENABLE_YOYO
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179641680739.1879734.3568044036716981779.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 20:40:07 +0000
References: <20261204065921.108324-1-ajay.k.v@intel.com>
In-Reply-To: <20261204065921.108324-1-ajay.k.v@intel.com>
To: Ajay KV <ajay.k.v@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com,
 kiran.k@intel.com, linux-kernel@vger.kernel.org, luiz.dentz@gmail.com,
 marcel@holtmann.org, stable@vger.kernel.org,
 chethan.tumkur.narayan@intel.com, lakshmipathi.k@intel.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri,  4 Dec 2026 12:29:21 +0530 you wrote:
> The debug INI file gates the yoyo framework behind a key named
> ENABLE_INI, which says where the setting comes from rather than what
> it turns on, and so reads as if it enabled the INI file itself. The
> other keys in that file name their target. Rename it, and the driver
> state behind it, to ENABLE_YOYO so the name matches the feature it
> controls. The same loader parses the file and the accepted values are
> unchanged. ENABLE_INI was added in this development cycle and has not
> been released, so no alias is kept.
> 
> [...]

Here is the summary with links:
  - [v1] Bluetooth: btintel_pcie: Rename yoyo enable flag to ENABLE_YOYO
    https://git.kernel.org/bluetooth/bluetooth-next/c/a93c35c09342

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


