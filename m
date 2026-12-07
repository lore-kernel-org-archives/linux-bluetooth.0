Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679011;
	b=EWa+FCQdIyKSzP534XGhia3FxsipU+Ep2tTARXmPWt05G2aUC4cuTPhIxMQ8N28eTeAC
	 ibAm/rLtAVp76aeei91DUZtZe2gwhBMMimv0drr29Pl+FLOSbzyNuUi24YtdTho1jnZdS
	 M0WSzLnjQ8VSIu/mBtJYNJeQhNTos0G2K3+pQDaL4XAqk25zZV1+FBwk0/TKh83uMF/r7
	 CLOK75nbN4Cfvsdj3lY6J54ZaoRpDAerJtd3/qV5kOQ+5FpOvZKdOMeDQXqY0YVfXMSQa
	 +Ur8ntvXsaXJo+H8aY+JHB7ORUfG6hquMCfPfKl1cJ4ByABbfbfO7wQ+YdbcGO4YopA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tBEZ8egzj/zlxNSQwt9FCZQa+Rypy+87zSL1TiEx9sk=;
	b=wB90A+RsncAWV8EsVimfg9UKGLPfEW5KUIDUAIcc9aOuVQb+SGZ8RbjXw91zzcmUAA4Y
	 IAFTMXmy2f5vMgSj+F8OX80unJm4S2YEJooMo9nq+AaR+kwNo1vHoX3/CuA63gPAKeEIO
	 L6NdtI/7N7Tt99EoaG0yX7G3pL2+6ZIWfvxkHXuGnD/mOeENvnXdBpAj41EUZiShACNXe
	 21FcUA/HXyTFzT6qoP+a++jSA4O3SbJqDqF+jxJgnvOmEo69FyY/ukotQYZwYmEXJwZaH
	 4ZKHCCuhR22ms+dIcjJjTYxegdJ86uIOvRKzu5RU6KSuWfimdd4mUCQ8OEY8XMrc1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQLfdTYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ADD606A6A3;
	Mon,  7 Dec 2026 21:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQLfdTYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D631F00A10;
	Mon,  7 Dec 2026 21:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679010;
	bh=tBEZ8egzj/zlxNSQwt9FCZQa+Rypy+87zSL1TiEx9sk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gQLfdTYgFplp5iWb71WX3ogd24ptoNmXYE0OqzTNJfOO80v+zuUbdf4zqzynhfKpi
	 q/m/zDhAmRmv+7D8H2KUYJ3GprtciAChhEqAJDeEOK4i+aVFXV7BRamgquuVYvrIy6
	 QQIjhtr5NIEMgAdemZByqgdufXojxeU2eAoE5SQWk2kRK5TQAlo8YV+50L1aJFu/aY
	 vPwsIV0hZ0hS/dRZhblzysBu7BMYi6oTzOt29ARF82eQl87mpKUnWENHfsUO+XmGZt
	 y0Kty2leNzbsbUjqLVClZxjxXpdWGfennwjRaEZ7PdHZjsdNPt99GYoIEepxFtOoQu
	 vURHx9l8GCiNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B41380044D;
	Mon,  7 Dec 2026 21:30:10 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: hci_event: Ignore BR/EDR-only events for
 non-ACL links
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667900914.271656.12708440541827731836.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:30:09 +0000
References: <20261207050802.549876-1-deaner92@yahoo.com>
In-Reply-To: <20261207050802.549876-1-deaner92@yahoo.com>
To: Jeremy Dean Clifton <deaner92@yahoo.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 05:08:02 +0000 you wrote:
> Authentication Complete, Read Remote Features Complete and Read Remote
> Extended Features Complete are only defined for BR/EDR (ACL) links, but
> their handlers look the connection up by handle and do not check its
> type. If a controller sends one of them with the handle of an LE link,
> the ACL code runs on the LE link.
> 
> For an ACL link still in BT_CONFIG, each of these handlers can complete
> setup and drop the reference hci_conn_complete_evt() took when setup
> started. An LE link in BT_CONFIG never took that reference; the one
> that keeps it alive during setup belongs to the remote features request
> started by hci_le_read_remote_features() and is dropped by
> le_read_features_complete(). The event therefore drops a reference the
> LE link does not have, and refcnt stays one below the number of
> holders. If it reaches zero early, disc_work is queued, and once the
> last holder drops its reference, refcnt goes to -1 and
> hci_conn_timeout() warns:
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links
    https://git.kernel.org/bluetooth/bluetooth-next/c/aba6e9caf4d1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


