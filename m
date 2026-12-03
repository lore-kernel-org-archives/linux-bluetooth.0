Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329808;
	b=sISLALp6eeLOa+alMvNcRTm+DhzmtVmyQxiefJ0WmDCVJYBZwkvZ54imm7wx3PwqvVge
	 pzgsYQtBDM41nDZOfrJR4otgp2GgP4w0oomsYMKHoZ8L29YvERZ6Vt9ORlxyZPkFNI/17
	 GsI6Be/wGtoccsvd+B5wMbWIx3ueCS/6KuC+EGZCYzJ3/t/oMhuhWd/BNuNRzYA/yqDiF
	 PE0Wt2v/uLIW5hUzJhSyLYMgbfjRpF3Y5ftLxHQIPsDAjkwr2lhfeI28JlPMdc11NNT0X
	 iNey5m/c9KjfvvmMLeYaGDtiE6OSBFoFhvh1NyafbQcDPYNgEE62uz8Sd9wuSEqAWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NG21SCU4XShuCbT6o+oWeIYsBHXSxNQNYN5PuHoVBbM=;
	b=jQA4mCQvDdxEYAKjAXmWjDPOF5sbObziShJJPqOVoGIiKrPYB2J31FcPvUsgb5EMXXei
	 +VHEWSbc8uzefF6q24VQKfNNEItnsTKdcVkGbx0fjCaV9CpzL9Pu0T82o27lTvu7GLk+o
	 7Smnj08ZtBxecqAxbbiswxKgE5uSI/T66oAHKcd1EHOLfZkIh4jM4YQD8YMz+1jvCxy4/
	 WGCtOIc9zRKATYaR+8ISnRsAQPv2A1QEyQpbEQoyGoFdyKS0nH0ExqVSTgCZq+7tH0cgO
	 NCaNypbg75PP0q+MhkZ2HNS4VROIaJxs4QU63cCZoJTQWxhSBtXMhd7MoPtYwlp5K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiyfvSSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C45606A33B
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiyfvSSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C381F000C2;
	Thu,  3 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329808;
	bh=NG21SCU4XShuCbT6o+oWeIYsBHXSxNQNYN5PuHoVBbM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oiyfvSSSOFliq4X40S47vX0GkrdS1MHf7OjdklfuJrF2N6KkD8ODNrw8tEr5j8PN6
	 zGuYtmVELNla00Cr2iStgE7fusPzgLYiY3V5spuQNzNt5ZIwZrUW5IjNYheIJ36Eop
	 QNEdVr2Lq6IZjJbtL6Brr4fOf5RDWWQ/qcv2TuDx2cz7wbHhCkY69na4LD6mjvbCGv
	 G4oln2cdeU0QpqOXAXiL1jPrl96jX/JJyc2GAfGJnThm2xsiIcVIi1gUBf7GkiRrMC
	 RVuqCkUUhsGPi52/pewkVb6jGJPcig8Xji7v3hI6ifcsqRWUcPj640hV4T26dfRTOS
	 hzScm6g7K0xdA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B253823014;
	Thu,  3 Dec 2026 20:30:08 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2] midi: Fix stall when timestampHigh is zero
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179632980689.648684.9837053074953677542.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 20:30:06 +0000
References: <20261203164225.3278460-1-nauta@google.com>
In-Reply-To: <20261203164225.3278460-1-nauta@google.com>
To: Alessandro Parilli <nauta@google.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 16:42:24 +0000 you wrote:
> append_timestamp_high_maybe() busy-waits until the high 6 bits of the
> 13-bit millisecond timestamp become non-zero. This was added by commit
> c29241fe129f ("midi: Fix random empty timestamp_high value") to avoid
> sending a header byte of 0x80, at the time the parser in this file
> treated a timestampHigh of 0 as "header not read yet". Commit
> 220f102c8db9 ("profiles/midi: Fix zero timestampHigh") fixed the parser,
> and the BLE MIDI specification allows a timestampHigh of 0 (the header
> is 0b10hhhhhh), so the workaround is no longer needed.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2] midi: Fix stall when timestampHigh is zero
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=259964743fd5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


