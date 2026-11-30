Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068819;
	b=mYj0Isn6HWnjSPIiYUWtAl6JaH9A9m21piOWQcHtJ0yx3KJ+F3MKO+3N6l2+hpWkHJ3K
	 Gvuc4L7PnOcZK/1MWsSXsE5TYNUqveIiKUNQtD6uruMCFo6ns39Rs+/d/7STdZkbChuVq
	 +1295LpvKkQjebL5Q7ko7FgnbhsajcZlk9LjFxHrXXlPtGsdgf2Q4p6GPDxzgpheSxlLk
	 pvzbOrREvb8AbfNfQZcGNFIUQAsFfCwMp2tSd4NVTOhMv+M63nJbfY2v7bUXlW7VDi2Cs
	 8N/qlihWaSTF7FkW0g712sgex91z30Ve4TZvtvXe0P+uNdl7I3083qF7fWrKlnPNznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068819;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ch4KLoWJpAa4lSNEs+TCa5oCRnIIKruwrrCDar4Wo7o=;
	b=C9Nt5ZfKdcc894Nja4LAyF5lDvhb3fJl/t44/6bu5G1cnonKBH8xWWcW9lcivLNd1cZu
	 BJNMPMcJCukYJyd/4DlaM/fx/jewjimO4HwjEy5TfFvzw05p442S2J5XQ6jcgJ3EwDghU
	 Xwqyeyn6880qkmEWNtO85NEcgRXd+NjH+RI5CFbe8Gofkw59kImLWODqaq/pijWxLHOK5
	 7NqBpT4u+08dw6qsh8TMSGz3Pnu70xWiUGQLaWhXTPTZBzQHreNXpf2IS0OzxUX3DPHzw
	 DDLJwBJYiKJ7JxV4j/1ScY8U2QdRLdQbQvl3bZ7ce/y7UAaM+SPXWciS9a8Zh3v88AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C5/9IN36";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9A3606A33B;
	Mon, 30 Nov 2026 20:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5/9IN36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CE01F00931;
	Mon, 30 Nov 2026 20:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068819;
	bh=Ch4KLoWJpAa4lSNEs+TCa5oCRnIIKruwrrCDar4Wo7o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C5/9IN36exJp9Ai5jKsvggPRlnCtKsoGqoTfNgwyeXwqI9nSS1qsmCOM825/z6HLp
	 VqOeUzza/Gsg6IwMlcTkHvdqdiyYr9t1h0l/o+zvVaohx1PBJIIFCqKKCvhAj04lEv
	 ArT4smecuSTPWre3rH2GdeKkYxFk2QgaCnlA2TGFRIZadIE7xJPNWrIJOI99RL/0Ps
	 QYwlCemrLxkxVP+VulDKpDR/XDw16X6myc8KQvOk22zXB4NUf4lf1ya4bZ0PNLCiwL
	 v58xVS4QRiTvukAqi2nMFwgpWaNWfr2vdUEkEikWWsWAAVK3xHaMd5xJsIHMJuwo+Q
	 iufg3YYUwvv4A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717EA39E8A71;
	Mon, 30 Nov 2026 20:00:19 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: MGMT: Fix Read Advertising Features hiding
 instances
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881799.3991376.11787369999469899091.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:17 +0000
References: <20261126161933.923041-1-yaroslav.voytovych@gmail.com>
In-Reply-To: <20261126161933.923041-1-yaroslav.voytovych@gmail.com>
To: Iaroslav Voitovych <yaroslav.voytovych@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org,
 luiz.dentz@gmail.com, brian.gix@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu, 26 Nov 2026 17:19:33 +0100 you wrote:
> read_adv_features() is meant to report instances 1 to
> le_num_of_adv_sets and to leave out the mesh instance, which is
> numbered le_num_of_adv_sets + 1. Instead it compares each instance
> number with the number of instances, so an instance numbered above
> the current number of instances is left out: with instances 1 and 2
> added and instance 1 removed, for example after its timeout, instance
> 2 remains active but is no longer reported.
> 
> [...]

Here is the summary with links:
  - Bluetooth: MGMT: Fix Read Advertising Features hiding instances
    https://git.kernel.org/bluetooth/bluetooth-next/c/1ba14ad45de9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


