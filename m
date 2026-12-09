Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835012;
	b=A121fzTSSaJnNYbjCRnwPiH+g/+LJO09BUMlu5Uvi0X4aVvxPXXXKElMmpZkKreMBxTI
	 X40CLted7C5HKJl3B9KnpZR9ix5Mj8Jrj2/D7bE0R6M9rsHwfl3V9T2M1+4ZRFiSengoD
	 kaNzM/V05y3tZTIYaOaMOj7WXVQciouYLbByOIXX/KzGKNvS7aE56usN2rzg9Fvvs9Osc
	 HYFFh31yJWhN+SOkIZigOZLBZBHF9ue2V3TMtpegGyyLKDT58xhkvf620MLm/1HNHjrwS
	 QUThAhZMUE64F9qwFO6YY3HvdJ+Mx0KbX/8G2W5cYV2s7MjFCc0Z3jRsF3F2qKjqFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/CkBpZHF25yg/bETXoLE4O0Glu7OCu78t4mCJs2pWN4=;
	b=hIhiw5npGL4ihFx735GoA+x8BTYMH5s7ogeGxblZVKV+eB31ENXyh9eSl9ARRdtOTlXj
	 n+aKDbcDKh7S1wrVjGFPRujHE8abUfG0BSObwnRU76ef5B/n3XxpyKxPQqwa0jED+ZmBD
	 kJx1SCZu1ltSHLNJhXXGRU9X7bFviI53NBWFCO3zQ2CHy2buzSvsm6iJbr8XL1HSFone0
	 tfYjUWzug+GaDsMNwq0kpvvb4d6GHVN0jNer37WhimVU9pgQRHxF3fZO+V0FYLYZkhoBw
	 +LmHNwuxTyjiwCaQiVkCRHK0ndbc3q80SyKSIHbuwr2GCJspGPFvHcU56P4161S0YMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVrUkS1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B76D606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVrUkS1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F7D1F0092B;
	Wed,  9 Dec 2026 16:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835012;
	bh=/CkBpZHF25yg/bETXoLE4O0Glu7OCu78t4mCJs2pWN4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DVrUkS1Wz7j6UkNaQ1AZtnhx97zJwpY6ZNzUNGXJDhyyB2EniYLipk30HTw0zOIEd
	 N04Oonc9g2MMItIcVdbSG7gOdOQFpq0nY9eDiE0F6L765hDpauiEZovKP7pJETeAkm
	 aw8God90gXeHKVe2/UtCOR5XxBcvdnzUkrMrnLp3rfjQxt5YGg/so+eJ9PRLxp2aNP
	 sCIGVVoG0lhMxUzGsJT9iEOLyMxSKLIbnK2hlLUWWnve57NpkZ30+fwvwFUCaiJIBu
	 NVh4ZWBLNo2IeY7cgW2TnjSn5Bqdn6i2jBjvKmOb6tgwwZYUu+9BDUr9VMOvGHJMkM
	 HXUaasfQJXKEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB4C3809A33;
	Wed,  9 Dec 2026 16:50:12 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v3 1/2] gobex: Fix unicode header length for non-BMP
 chars
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501064.2493506.12028162255123761801.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:10 +0000
References: <20261209113400.203382-1-akolesnik@astralinux.ru>
In-Reply-To: <20261209113400.203382-1-akolesnik@astralinux.ru>
To: Andrey Kolesnik <akolesnik@astralinux.ru>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  9 Dec 2026 11:33:59 +0000 you wrote:
> g_obex_header_new_unicode() calculated the encoded header length
> assuming that every character takes two bytes in UTF-16. Characters
> outside the Basic Multilingual Plane, e.g. emoji, are encoded as
> surrogate pairs and take four bytes, so the stored length was too small.
> 
> g_obex_header_encode() then compares it with the real encoded length
> and the assertion aborts the process, e.g. when sending a file whose
> name contains an emoji:
> 
> [...]

Here is the summary with links:
  - [BlueZ,v3,1/2] gobex: Fix unicode header length for non-BMP chars
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ae69261cf083
  - [BlueZ,v3,2/2] unit/test-gobex-header: Add non-BMP name test
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8f0cdedee6c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


