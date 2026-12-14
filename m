Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279606;
	b=Qt+yQavp7N9joRyw477shEKqIt+SqKwDmDdCYl2I3yuk7cPleggnfw3T5yhhW3YR75sk
	 RxJ8FNqadabrv+ByVcl/FeQnHbj92vUdFaroyq8sljCGcoMmsjstoAoeNmdmm9W8c/ZHt
	 Qi8iwaX3WuE4dODEIxc3JsrY35LQkzcrSZ2IDBmVQ4s9OVi/KoH28GZJKJi1zGqua5XlI
	 gS7NSZjd0rut2oskPUe6JSs/KeIQsIgrJ+Z+SgneCJdRh5idp/Lmq1eWYynaKRUxZCQLw
	 /wudBd29XNFa6X0IaYb2ejE6y1Hksb+m6LmsU9ZB0s+p6E9xWDt9pJgDGueZsGjZeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7+hdc8DymOa9rwSLYCWEvxEi4QD2YzVv2U0Tze7QFTQ=;
	b=Mn080rLXPr809uGOO4lA0446N7yK8l5wgqt/s2bXTQnBrVmxVxP20WdfKTu83tC8c63b
	 OFSgl2DZegquEQnrLGOmXa/q1WTrBiovAXDCVAmhVXYjR6Pae66OZPxJ7bYMnGX3D3o2d
	 Kn1aeKBnC+Ie4brwrRvxVjzs8Y9UaH02g+Q8Pje5OJk4QZ6bp1NaPO0nOnL2Nzv/TYOyE
	 /sUnr5xUtIilYUOO/bZh5/t/fLVcEeMghaouM0de+3JupqDYozDp4Wwtw2nI1BjiK4HPs
	 Ddkzbpeukh+5xK1DWPpncTnEeiysLxlB7YwNJ1qGB+nUeebijF2rogB4l07AY+CkVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isLiJWxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5E4606A321
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isLiJWxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266811F01566;
	Mon, 14 Dec 2026 20:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279606;
	bh=7+hdc8DymOa9rwSLYCWEvxEi4QD2YzVv2U0Tze7QFTQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=isLiJWxdo8Zo89mgpzFkw8odcVHj8dnOYLkLxXs9nVpTIhZj+RhA7BFr6Xa58fZ+O
	 CbyMoo0uoXvO3SeaG2tVJJAUUFfZTCnSQPgkCCX2kbV7oxcIZvCDxl8PDKFmNtACIF
	 Vcvm3V5sJqe98sy7c4POxYVmL0dWKx7ZEphNBO68MZUreglHIWnxPKvrQqkiZcViCO
	 y0gdMvnKxOyc1VYMRYExGVrXImDJZQl4WxnBW7qno3FtBWszpyNrlb/qk6KRYRVn/1
	 j5nvv6qVhdgPcNpniVUqh2VkW8YroFFVTKbjfngeI7b5C8nC0IpYAw/V5eZ1+Gbjgo
	 XU8AwHpWB5NKA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA833806672;
	Mon, 14 Dec 2026 20:20:06 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v1 0/3] Broadcast Sink QoS fixes and tests
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179727960490.3644642.6777585620922657367.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 20:20:04 +0000
References: <20261214172822.1053639-1-luiz.dentz@gmail.com>
In-Reply-To: <20261214172822.1053639-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 14 Dec 2026 12:28:19 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> The maximum transport latency and the retransmissions a Broadcast Source
> sets up its BIG with are not sent over the air, so a Broadcast Sink
> transport has no meaningful Latency or Retransmissions to report in its
> QoS. This omits them and documents it.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v1,1/3] doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=9c70544bf3e4
  - [BlueZ,v1,2/3] transport: Omit Latency and Retransmissions of a Broadcast Sink
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=e77fa2321b34
  - [BlueZ,v1,3/3] iso-tester: Add broadcast receiver static address tests
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c0a730900122

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


