Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572018;
	b=MbW324+z4m9ZiZy3AJLraLAxSjQZpMhmWwB4UYvKzQsvjMHFuHAS+PawRpJMyTg0mX9/
	 aZBzY9i3g08fZcselyJ0tXQ4TiMWZHEynIoj1QxQESlop80UpVV7ITyWrJi0ASCnkXi/l
	 gDXXben1TjuMKWMo+KF1J2Nq1c2ggy9tcYlFU1WJ48rbM2YYZJKigPOz3KQTCxiv5YcLZ
	 KZkuoYB7JIoYJW1rzoXKwDaZQrAJt7w19y0C4IqIImDnHbBC0JXABde7Ga+VC45coRFO3
	 U7Q5D/3iHEUcTc35O1g8kaV9kVIsiOCBRj6E+c85yfI7Lwdo0UUD8Q+kl92EFvuhtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ut0rLjoUdgEesYN5/AiRounkW0gbRBY9KpW9wlKyP0I=;
	b=wJBJxRGbHeRxUaE2rNVLsL2T0/R4h+iN0rXmHBH2MVoWvmPmrzI7j7v/2Wl2aQYVta4d
	 OBe2/cIiKPkpaNAoORB+K9D8qimk5Trv4yNeDm8DDjFfSptJhXkiLQYBYsKeiMx+YpTgs
	 GR/wxDydb0otJiUTAJUU7auerT7Wz9jJ1gg/UWQhqO2RQnZ3/Twab8gsFhCBvEC/Rvuf8
	 kipaJpRdBOaS97y/+EeMyhERQpybxY28f5luBw/WUEk7Lvnp7pPu3ix0y5p0Bj3gO5OVR
	 JTHwYMGYHzm4nTmFrgh8OAqftOrgAc8Q2+gSthn8DxWF72PsEsj1vyvjcwIGOnDN1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIPvpIPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A82606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIPvpIPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC4A1F000D9;
	Tue, 29 Dec 2026 19:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572018;
	bh=ut0rLjoUdgEesYN5/AiRounkW0gbRBY9KpW9wlKyP0I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YIPvpIPB1AkVSZkMzIzyedJZWqDLhf1vCUebjVPsg3oIEN5KTt2cbXcORBkfjwvLc
	 UPb6QvhPbMiLR+rrPfdnZqBhscPov291UA/rIFKQ9FhnLavAHV90BH9MXV1FNVh4t2
	 p1WkDaiPDrTMyHotwaCc+6petyXINh3pbpavabfN06+NU05IJWMSw8lOrXd3UAaYh3
	 oAQhioz2ASVfo8v7tadrye/tiKF7ClsvFyF9v7J2aEYfSOjrEm1Yj3MooUG72OsJZI
	 nGhc0FhBIGF3yCw8K2y0GzNFE8d6RO0lIRid5DE5dy+8GqHeVZTkDpXBTAGMbM5gHt
	 qTpcII0szAgJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C20380820F;
	Tue, 29 Dec 2026 19:20:17 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 1/2] gatt-database: Restore app CCCs on reconnect
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857201653.3016627.1177158125923768912.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:16 +0000
References: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc>
In-Reply-To: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc>
To: Tawheed Makhdoomi <_@tawheed.cc>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 25 Dec 2026 13:07:54 -0500 you wrote:
> The CCC state of a bonded device is kept across connections, but the
> notification IO an application hands over with AcquireNotify is tied
> to the ATT bearer and closed on disconnect. A bonded client does not
> have to write its CCCs again (Core spec, Vol 3, Part G, 3.3.3.3), and
> writing an unchanged value does not reach ccc_write_cb(), so the
> application is never asked for a new IO and its notifications to that
> client stop. macOS behaves like this when it reconnects to a HID over
> GATT peripheral implemented with GattManager1: input reports stop
> until the pairing is removed.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/2] gatt-database: Restore app CCCs on reconnect
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7344cbdba515

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


