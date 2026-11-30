Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068818;
	b=weTA1qIU/uBup4sppxG8RgMFHlWHF/Ay9NchotlH8dke1FvCjArend+twMaW01PR1AgU
	 hqdd7izwHUgVVUOcTFouUyjX4xE9VR+r+jd45yXnpxURh+U3ue/XsSJ/vi2rxJb4Gd+aN
	 bWQ0k4uUt6taj4B52SJyno4cO/5lSUZWTmrBYga2/dIyunoJZfhN36UdeIdEU8Q6ugXHA
	 tB6J+UznBoJ7bUiOQ8juEPutvfPRjUGKqEKQALk9JlJ/N8HF95eegBwt0LYB/wBStwBdu
	 VvhefkgeB88R22Knu+0PHMmxmzZCOPBzBpmjjSH1deWfBjLERnaNYh6BQBOS+rgsTyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rM3gXv23aFqjXUnmfg9e1nDcbT7bonejodEa/fF5W9Q=;
	b=Q6xCVglGzC4r4aiPA4gr8qrvxKk39K/NlWUbVIIfroaggWKxhSqTAmiP68F49JyHumKC
	 l0zcUBNeGjOpFBYSRiR49Zd4RjP6YJ2/Saib0zrearPmYaOq+rvnASKZDrNQZTMv7EWBC
	 URfUZdOwAIQBK/8DhugXPomJ7WpuHVtL3BpVsC/WJdBf3ZA9S/3cUIE2KHBUJpD0UMs2A
	 uEzayCjboagT5l1NwvOSdvLni34AZG6gfZDgntQaSLDDb8YYGnQeDEJAodhgONdK+R5s1
	 /7iNbk+u3sBiMQS6/hj0COnOUUfUCLeFDvf51akO72unsbVEYM0eDyjxYPDW7eF9Utg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avReo1oB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C060606A337;
	Mon, 30 Nov 2026 20:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avReo1oB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013801F00A16;
	Mon, 30 Nov 2026 20:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068818;
	bh=rM3gXv23aFqjXUnmfg9e1nDcbT7bonejodEa/fF5W9Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=avReo1oBjp5ZRlzV6BWqa4rdrs2tQbkNgFv5PMZ6lAhFJt98tAmqPqaf47X5ibaoA
	 0519unpNbiEoAFcuYQNGn2zd4/eZpRHdZCEmuFUQKL6fyc9NlMkJUpgIVaV8k85n4Z
	 we4kzf06vXVXlsPvrU//hszCsUvVyCDkxC6EVJyhWoYPpfOCQ0Ufd8bsrfm83UZXSB
	 0ynQ8r0rP5+b7IRwoBOp4CHXx7EpRKaoQIGnrVSgY9bvzrbxXzmnuZFmue1KregXaz
	 RIEkSTFIVC5snzKDxufe70Q+U8s2tPeLbjeInJ1o2IVwoUlaKYIFAZ977vpuf8wo39
	 AtoCeQL2oxMMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB88A39E8A71;
	Mon, 30 Nov 2026 20:00:17 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: virtio_bt: fix skb double-free when send fails
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881649.3991376.4330037797610160331.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:16 +0000
References: <20261127070813.662250-1-17868388227@163.com>
In-Reply-To: <20261127070813.662250-1-17868388227@163.com>
To: None <17868388227@163.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 27 Nov 2026 15:08:13 +0800 you wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> A double-free of struct sk_buff and a subsequent use-after-free were
> observed in virtbt_send_frame() when virtqueue_add_outbuf() fails.
> hci_send_frame() frees the same skb again after hdev->send() returns
> an error.
> 
> [...]

Here is the summary with links:
  - Bluetooth: virtio_bt: fix skb double-free when send fails
    https://git.kernel.org/bluetooth/bluetooth-next/c/33b28d089d87

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


