Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679012;
	b=E5qVRFiBKgqfoESNEhulW7KK21LIMzb1LM/fsIJhQxefiEI3CuhHp42rpZ0BovmuCo0w
	 22XeHl/6lipK4Ko6ecZRqSv62Cc0LA2v/0mKcoh8EgTxuwZXPlvXUbyYZmumqLOYPrv67
	 hmCmhg7Pe0tZ13TIbHgPDcR8vhuVdyAUJKttoBM1bNLoyv6RsYuxyULLO0pKZHLfDe0OH
	 Mt+1PC9YIUPW5EWy3vkh805UU44JPJyBxnbXLPQ0a0ktlQmzYnt8Tsyjgp1PFl0LTxIkB
	 K+L1nhrGXSdYjApWAqSMV+mM458z5ZfygnnHVO5ml0eFPQl6FaZF0ecpWyiVyWsvqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kXC9YkdSr/d95A8uEG7SFDBWozeql9g8qliTlpe7/7g=;
	b=VYD5gVCNlnqTwpBHE0wZpWg8gSMyEGfv11KIXELmvZRggHFlm37sI+BzPn39tWbD5III
	 8mLNGmgKxlkbPfnPYa1V/L7oy8V3/HDbE067B7qWq9CunAsH2HCYdii+LCwHykdbTVeWn
	 JCuGExVlWR/ZsH8SF90XEDRHGhn8wT9Ll+xbWdIVyb7rYyXUAioznVUiidvtRyarXjeYU
	 3L2x2EEwHLBZRs6y2n9UQqk7sPf3MQ/8R0SZCF1IPSTJlsec9ZN9eX1lLavzZixURm+V0
	 8fG5YvZ6kU0+icDV4pa3q5hYqD4L5KusQ6eSwdySFqYHwOwoCu7XnxIZ+xZn5AEP9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oSPt/oR9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B09606A682;
	Mon,  7 Dec 2026 21:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSPt/oR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CEF1F00A10;
	Mon,  7 Dec 2026 21:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679012;
	bh=kXC9YkdSr/d95A8uEG7SFDBWozeql9g8qliTlpe7/7g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oSPt/oR9qdbdQYxFg21wMUGZ2A3VUkKtbgvpc7PaP5CkSJ7M6mKGV1qiPNRhwhLUX
	 /eVxYg7TYqJ4+uIoSPM/Ipm14bojWcejVXUt6pBh7GhwzKlq01hz2JwS2ZXPVMlO5f
	 /XeYDtP7X+ANauoDa69Myqt39NnHJTfs5S/uYo7IAu5Q4sCXCCvAzCo/6c9fBj03oW
	 VmL2XgYHM5zya8E+qPHMQS4hH/BnAc/2sClvISa5XT8oGjILkEJKJYPavc84mKbBs6
	 pR/zofR9Qc0/i3ooS3LE3QHlu3qfJ9d4m1Uoh6mL6a9zkEvdnVOiYBJ3QWqyM1AvYs
	 nos4PZZvzPe0Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C973380044D;
	Mon,  7 Dec 2026 21:30:12 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667901064.271656.12198766588108712883.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:30:10 +0000
References: <20261206003203.76893-1-alishmery18@gmail.com>
In-Reply-To: <20261206003203.76893-1-alishmery18@gmail.com>
To: Ali Firas <alishmery18@gmail.com>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 iam@sung-woo.kim, pav@iki.fi, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sun,  6 Dec 2026 03:32:03 +0300 you wrote:
> sco_conn_free(), the struct sco_conn kref release, cancels the connection
> timeout work synchronously with disable_delayed_work_sync().  It runs in
> whatever lock context drops the last reference.  sco_sock_timeout(), the
> work it cancels, takes lock_sock(sk).  When the last reference is dropped
> under lock_sock(sk) while the work is running, disable_delayed_work_sync()
> waits for the work and the work waits for the socket lock: an AB/BA
> deadlock.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()
    https://git.kernel.org/bluetooth/bluetooth-next/c/b238288b7cfd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


