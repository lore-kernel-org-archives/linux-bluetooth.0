Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068812;
	b=2/3r/xA+HQSMTptmxPqKXLx7qFYjmRRwpsBYdZ1pPn/VCVNeVePaXn/cG1N08MLK7gdF
	 5TLhwPvhSmw3+Aw5iNFm+QIiTFGpdFr7f+iQHAuNyBXLEcbnqslRrwZGE6c6LSlg6I2h0
	 QA7xFdXiu33W0PlQJmLipddS0YeiHCJUGYURzqEDniI38kIOvkWGBNUwjnnxGERwSHe57
	 vdAhccudKsJYtQCNw4+b+gYoqBdJH0xGVgrAv6/OmTKoVZfQZXraaBpSa4wXKuH0IsZ+G
	 ILGdg/tMDwqkm6SpADDznBGndCB2dsqtWCaavPoVhYQ2za2CqIoYzxuIgCoPD1yk+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SORHGaurKzlZmewFAx1/0MzEAmkpVPfk4zeOb67eR4w=;
	b=yXes/Bkkh6IJDFtdxMhUvpipUyud4I++5VLAg1OlO2Wo2iMarmjeLi3kYrSEQ/n2aqTC
	 FcwIxgiGZ6hG5+Wac/5Ju4573OSYIGJCJS2UiibUmKIMeHZ5BqVVCsqrdKoV5odJ12SYI
	 aly174QGtTOUpC+bM99iZ7ZUJ9g42KJEG2jHJE8GZSiPmvL1PxNeELTQ6F9d8VQQd3qPU
	 kKDb7lDHqXIdvAxqLMVa0Qd5IoJjDtknqoRDTy7rYA5a5t4yJYuGmGuHuMS8zQ/UwXXLb
	 WRPC+lDZQujxJO310o+OQvLoJgzOlTGTUWvOtjL4hgSxuVdGYZ7pA/q2dyqhqg6lx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HW78Wu/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B3606A33C;
	Mon, 30 Nov 2026 20:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW78Wu/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36CB1F00897;
	Mon, 30 Nov 2026 20:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068812;
	bh=SORHGaurKzlZmewFAx1/0MzEAmkpVPfk4zeOb67eR4w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HW78Wu/JbL6j6PQuLBU7nWqm+1eK11+M0rjLH0klAtM0Ww4Q7YlIpfBaam3DqD/Bx
	 wK2kYzWHfX6ZHHYvuwmgg+kZX0+uDYgKTbS7vpRFONyCuS6uePWpITejkdbyGgYnOV
	 nd12hwI1Hx5O+bcSwLsIi10+xGCACj4VxmSufsxbP/hS/F4D+NsJ840Ce5yNAfaXzx
	 N30cl9EoNhlTOu5bdyMrOVQ3UF4GEvhcGwOWVxVNrkMMVi5f+okEVxa/fU3JCoRjNR
	 ZwhrclaJtXzJV9FCvM56SPE4nM0e7iesHjx9SLoBEbyElNS7qPtI2W3nEEeteO34l7
	 hbUhT4VDod5pg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB95D39E8A71;
	Mon, 30 Nov 2026 20:00:11 +0000 (UTC)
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
Subject: Re: [PATCH v4] Bluetooth: hci_serdev: Unregister HCI before freeing
 the
 TX buffer
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881049.3991376.12957225047269891763.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:10 +0000
References: 
 <179571958163.81221.18219121256319863408.hci-serdev-unregister-v4@michaelmcallister.org>
In-Reply-To: 
 <179571958163.81221.18219121256319863408.hci-serdev-unregister-v4@michaelmcallister.org>
To: Michael McAllister <me@michaelmcallister.org>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, brgl@kernel.org, zhaojinming@uniontech.com,
 stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 26 Nov 2026 18:59:41 +0000 you wrote:
> Unregister frees hu->tx_skb before hci_unregister_dev() waits for an
> in-flight HCI close or reset. That path can still flush the same frame,
> causing a use-after-free or double free.
> 
> Unregister HCI first, before clearing protocol readiness and cancelling
> write_work. Skip the HCI flush and close callbacks during unregister;
> the transport teardown frees the frame and closes the protocol and port
> once setup and HCI close have finished.
> 
> [...]

Here is the summary with links:
  - [v4] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
    https://git.kernel.org/bluetooth/bluetooth-next/c/0b70f26a31f3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


