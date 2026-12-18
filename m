Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630020;
	b=eFz/6NIJUGgpVk05YC8+mGaQBynyHXF4koibs1E7ZA+Kt4NfaiQkrIY3dURGs/pqS1iX
	 txBMLSecGSFq+cmjfnmjepl1HzfQlktgqBFwJNTcw4RlITfPAX1tTtt04X+jbjCwYTRcr
	 9Wti7y0rNILRqy9wtalCkhIM0z0DIgRHiKIXrPul98QutKugApttz9TJ7d94FhUjamFft
	 hXHAt1PMxIzsAFEWZqIvwKWZXXvPXkZHjpOoPK9IK5JAov+Rzd7GQZ32vJl/rhqn03L1F
	 XmHXrDdcf7WeKf6CoXoHVfAPre3A+ZjMMb/iOcJy9m0EMzZS6lrwJ0LRRhLUd9KHjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0BVyJtUXWwTop0npU/IXJkEL1ScBK4cxSQLxJ7Xy8Gk=;
	b=AI6zlY/5LO/4J9nA6rSEyRDL+sLBP1M8vsvrYvr+nq3EGrRHyno/tc6bN4cmomeHC0u5
	 eY7wNVBloYE9Fkvf+z6rus4QnaiLOkDDTgXUqdnlRWKv07zXYz3Re5mfnQkR4z6VJeR4/
	 1jN2IOPSkE6zrovrbow3PWSPK+uIgfgFQZn1AHUKU6BimgFfBHVOL8rqQeu1mY50pB8Y0
	 UG+lK7gLBla3Pw/C/g1gUpV0jPvLwTuQ+UhRDr7rPIRgMDx6kIj/v5agmEjSIc81UMFSx
	 pxwamuYCd4EHJAJKbOYS13o20Ta1EA3+RFI4lUWExoGKAw5+Ol1Ygml9YvjrDayEAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQuB83Ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FAE606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 21:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQuB83Ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4811F000D9;
	Fri, 18 Dec 2026 21:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630020;
	bh=0BVyJtUXWwTop0npU/IXJkEL1ScBK4cxSQLxJ7Xy8Gk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dQuB83MszJVrM0dpSJFpgEjEDocUrHXVmAitIvf4KtVDLqz1fSJf5X5sqN2TFqP5h
	 15oSA0+M6pTQ8CeQKZvO44tFo/UeQ6dVJ83uzt6tJe/iNDaCyqKsBu3QP3Ltmwn74g
	 RN41VQSArqBqKy9kDLeKBHvWL19tYRwWr2kShJzayFSIUR4YzGk3Hztc4FZVBBiBWj
	 kb0tmV1yep681S1pC4w3EJdfdou5whmMEfEIQPXn5QpZrUaTvpe/MebGjNlvpnI/Td
	 d78Yocyf6DWwNKVrybtKuozu+B6RigpiSj4mbsG+RX8Z43Ph00EeyuFmsq+pF8+nMY
	 /Q98pDahi2XzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBDA392ED58;
	Fri, 18 Dec 2026 21:40:20 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ] profiles/audio: Add missing null checks
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179763001899.1970512.1670442013744558001.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:40:18 +0000
References: <20261218151836.1289207-1-k.samburskiy@omp.ru>
In-Reply-To: <20261218151836.1289207-1-k.samburskiy@omp.ru>
To: Kirill Samburskiy <k.samburskiy@omp.ru>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 18 Dec 2026 18:18:36 +0300 you wrote:
> setup_create_io can be called with setup == NULL from bap_state
> function, and setup_create_bcast_io does not handle the case when
> setup is NULL. Only call setup_create_bcast_io with setup != NULL.
> 
> Values returned by find_transport_by_bap_stream are always checked for
> nullity in transport.c. Add missing check to transport_desynchronize.
> 
> [...]

Here is the summary with links:
  - [BlueZ] profiles/audio: Add missing null checks
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e213ddef4172

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


