Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418857;
	b=CLZ8XESfUIbtdMjdkIuJ6aMMT1tfysitvRYLKUimrL0fI7+w0qEOwkzXji8IwqAPJl+k
	 qoGzJLy3FxaxYC8T9ZtEyu29gMRl3f8fnuLWR2sZg+NF9iYCRLBm+UWaL8NiImt67kRgf
	 LCfFdcpOKgxYWRa1Yx6zXgTi19pHqcNiDRBChvBXYewoDbr5WFmjsQho0KSqlj4Czngwv
	 4y0u02J9Gh8/np7CKwMwEzeBJ2bEkXx+VJAmKwmrthA0eLeo1JzSys+fVaTeqEPZ8lPVH
	 tw6HHlhtTauqzx8U2YISCk+9bcLpiZaDh1Elq6FFxw6dkDmLn6JGiboCYhjEsn9MaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418857;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=JfVcn9UvXggs2Hg+NZ2S2XELKWB8XGIGH62Gbsxn+fM=;
	b=v3OdmsZIjImKXETjFp1R51WKKwH4FnDqsNT549tokn4uOEQu/ZXF5uUbmNAzMLl1Jreq
	 bej5dU80OrW0gTA1fnj+6jPzwOR8va8KxRcxDnBrHWKlh2kj1wK6yhjsVGBtdYFrwsg6+
	 2oE3ZG8dfamoqghr8NC8OFqne1xTroJDQQBNFx19iPD7qJ+M0drzqm+2m559Ht7pxsk7T
	 4w10YyOYFuxiVcmIhBFXX2zqpQ39U3D74pIo+NMTILR/jTxn8gBfANJZj+zE/1Bog/ymB
	 wVsSKRdmbfRKEuaFsCOn+wv8jZCWuSsnbCWZLPH8Jnh4VY8HzjZvy4unV/UUEk7JDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8hJtEGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D00606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8hJtEGB
Received: by smtp.kernel.org (Postfix) with ESMTPS id 823291F01562
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418857;
	bh=JfVcn9UvXggs2Hg+NZ2S2XELKWB8XGIGH62Gbsxn+fM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=J8hJtEGBoOh3JO0gX7BR0cTbNUTxqVkrM733RQyOONpK2f4oPbNvbLyjEqZ1NZUkB
	 tpamDj/DdwblWMTwwg30hXBNW4WiFnS9Cw1WPBzqakox2lQJ1XcZXvqAJbd2wd7nNa
	 YoPce39kAypWRdKbOqYXsaLg5jBIJYlBJsgmlgVnB2Qq5sqjUyi1Fws8tqzRAQx+vn
	 yHcwJILEb2MuyuW+f81NhkOw1HHANY6tglGG30sRpoD2YHEUo6A0ZJFzRz2F1Qwm8I
	 qATcaGCF5JA+uHa+t0LLIdvF2xAwWhT1jZa49sA94OC+Tl3uCq2x8+rDew2UTbbN7O
	 //P5Qd65Fyk4w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 748FD240040D; Wed, 16 Dec 2026 11:00:57 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 221754] RTL8852BE Bluetooth (0bda:b853) fails to init: Opcode
 0xfcf0 failed: -16, hci0 never registers with mgmt (BD Address
 00:00:00:00:00:00)
Date: Wed, 16 Dec 2026 11:00:57 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: blocking
X-Bugzilla-Who: virtualfoxyloon@gmail.com
X-Bugzilla-Status: REOPENED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-221754-62941-4lvT4mRT8j@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221754-62941@https.bugzilla.kernel.org/>
References: <bug-221754-62941@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D221754

--- Comment #14 from FoxyLoon (virtualfoxyloon@gmail.com) ---
After installing the latest linux-firmware updates (release 20261124) on
CachyOS, the Bluetooth issue is still present.

Before installing the update, I first removed the drive containing the
temporary fix I had been using to get Bluetooth working. I then restarted t=
he
PC and only afterwards proceeded with the update.

Unfortunately, after installing the update, the problem remains unchanged:
Bluetooth is still not working.

The commit mentioned in the previous message was merged into upstream short=
ly
before this release was published, so I assumed it would be included in
linux-firmware release 20261124. However, even after updating, the issue
persists.

For now, I will revert to the previous workaround by reinstalling the Windo=
ws
Bluetooth driver using the repository mentioned earlier, as this was the on=
ly
solution that allowed Bluetooth to work correctly.

I have a Lenovo LOQ 15ARP11 with, Realtek Semiconductor Corp. RTL9210 M.2 N=
VMe
Adapter

--=20
You are receiving this mail because:
You are the assignee for the bug.=
