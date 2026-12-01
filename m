Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108271;
	b=RLAnFKAAjrImOmjnH8Q46hsn0iOhzKpeORBAWrlis1bn0VLs3Bh837o4M+Q9Taf8e3SV
	 Xyv8hrxgq4FDZz//zBz7J+AvQmvH2A2EOcSZ8gOv3tn8JkH/hPEdnXwjHgb50ZPn9oSCH
	 v7F1GENnEu3o7NWhuk6yAwblxUvkJFOEIYDDmXAKbFQ/ovFBIqpeagotPrjpPR8daUV/b
	 0yJkQNenQMbc0LruROArvOdiAG92yXF4X1kpZ5Dhjqeq52YRabYa0JtdIbS/a49HvRZDl
	 +2DZr/nD/Fd4wUQm3x89fPspxAp9zxd/HJ08A1HQnr2Ude+GG9esaY0TqMbyKFC2VAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1BraXZ18ija58PPGggrkRG1v9ulsk0/WfQ0n1OzixI=;
	b=rtMj8oxQWxjkOmEaJlv/nd/lQPVvo7iMiPwsJtCeqzB+YLgy5K5ZFb88EtTrrZhMZX5q
	 3w6F+Kk9QVGFbWKVWTFI+Bb6kTOdmeHxJZko3Mz7YrAAecv7TWwyDVebx6FWcQmytVxoc
	 tr9cTI1XuPx/PRqL9+5QxGdkGXGITtvmpc2kIPN5PdwrWfw+LtCOLj4nkdCZVoy2PhxdC
	 fVqdEeRE+6nK71RXZRXc3D3hHEweHgq/bbZw20lls8whLw6+6JIBu8kRN3tY90ZUYN0Rk
	 s6yjpyOE68z3Ewg4THcQ7B8YibdwpxO/j6GFgQpjxOC47ndgyEjdWHlw0PfR/c/dluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uPPt/oaF";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA23606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPPt/oaF
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55b8cd4e2abso115728141cf.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108270; x=1796713070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1BraXZ18ija58PPGggrkRG1v9ulsk0/WfQ0n1OzixI=;
        b=uPPt/oaFt9wl3LmUN3+LxlfUkp9hhgh/ZGeo5jW0NCtzVYUsdBFpOjfrq2xaHAByG8
         cszc4N1uieza2SqEymHCpPpeGkZPPsmmYvtxMv1zkgTR1ZNVyovaGez9k+dNv/aIf5BU
         7nhLH1kFu0e6HZ8Ez80C08Hkc48BMGKxoaxHXa+l3ffOtrv9J9XbYYsFuOrvbF6N0DFQ
         wiQWlBdQ1SNHJ8JXJNDuSw1eEsW8MuaH2SBVzFxRh2WcwhcofxlBJtuSxqWCbHE4aOxU
         6W+6eQ2D7d0xy0xjDEt8ZAc2ilNTMBJhDU/Xe9e8ON33jc9HyM2Ymr5lPiKEbEQopshF
         6mqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108270; x=1796713070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1BraXZ18ija58PPGggrkRG1v9ulsk0/WfQ0n1OzixI=;
        b=QBpmrtq95k/YJVSz/52eQ//JQpzjlHZ6vp3Opm3jMOSEzuE4SH/xP8X9RVj88+MoMW
         hsoONpUTOdPJGvD3NdLujJOS/TF07wvZbbUeFEuDgLh9djbojmSWRoVl1ZbEHbTk2h5F
         Cviy8IACWK+x9luF0uiZ0von33FDMgmrWcZ6dOSbHxxGECNfSeGLxYYI3pbkecSVrTXg
         7F0bIvG0u24OaUYdsuvqJSDujwUXF4OafIwv5I8ev65ANleZTbEYBkjKYVYNkc3qrQlZ
         vzMBzGaUAlSauyfmihuL7VZof2WjJjfbfHXTOg7t3N2q4tjNPC5YuGI+LxgHPZRdMEmA
         6kPA==
X-Gm-Message-State: APuU4Z+KznlORkuwqmRMSQ/JQt0wlNfGDx0b02yaZtJxTF9SzC3CV2Tl
	VQ/6s1e+sPb6Zc9hCfxYnb8xnNy1wGNKUI2u8L2V5dU8ZJs/dP9oQnyO
X-Gm-Gg: AZFdTZcyR02bCcsX6oYEGUZOrCJSwzMeTzKGCpYFkdl3y6KQMiDV5tOfbeInQlO5Ons
	MNxNikzHF/K0DRji3E3U9AmBdDt0rU+yujPXExLVVc0ATfQsGcF4/zwIRd5M9gfMduapyEbEBRY
	n4k6nrnwVXs9ZAd5eGCj+4NvN4Ry0SEcwP/kcVDt3GvhSd8T+xyzopZvFlcUpHGxz+OVLQYg4Dd
	0wx/kYzwUm3loJJMnPzy4aNf1VzqqOBfTr5NEFxqhYqjhknERCK0ZC5G49gdhmtjeohdB1UsqYu
	1wTzI3qEWNAC8QA6h3IuWythZ03wTj+nrqSatfkACrfLvAplbkRJQiBt32wQorzfnY6xfx5aK3e
	12rw5WpZtOsRSFCuv7WzfMQYbNYP3P5hsRjpDWh6cvlxRm8lsIAbCsj7r6Rh0JN1yeWLtZsAd8Q
	6bGaNy+lK9a/Zyn2/HkmOfg3cy73O0lqv08cR+Zh3BDl4nVFfjp78etOOr6WhlUA7lzJBq9U3FW
	pHbwySFGvxIzryyJgbiMxovsLFTSdAGEsTxC6vNsqxOi59u6+LfnmJ0z3JGn/KDxxRrGxldRbU8
	uekyuNU0XEOipsF1BLxaysJ0tSmXNvBt392Mrv2oXLjkCnJvXUtt3DFUnAMp3bln/q2q1R3QL/c
	eNdlzhqXfXUgUHfE05rMpIfjXx8YVuRQ=
X-Received: by 2002:a05:622a:1909:b0:55c:e8ff:2d02 with SMTP id d75a77b69052e-55d76b34bdemr658244511cf.70.1796108270066;
        Mon, 30 Nov 2026 22:57:50 -0800 (PST)
Received: from Apollo.mynetworksettings.com ([2600:4040:a89a:c500:ff86:5e4e:eb13:93a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm160788976d6.16.2026.11.30.22.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:57:49 -0800 (PST)
From: Enjan Chou <zhouer@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: Re: Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command
Date: Tue,  1 Dec 2026 01:57:39 -0500
Message-ID: <20261201065740.1187692-1-zhouer@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZ+f3jbUS8zy_702Qf4LrHAYTREBmZ5MRsFYhQ7K=nO=7Q@mail.gmail.com>
References: <CABBYNZ+f3jbUS8zy_702Qf4LrHAYTREBmZ5MRsFYhQ7K=nO=7Q@mail.gmail.com>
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

Hi Luiz,

On Mon, Nov 30, 2026, Luiz Augusto von Dentz wrote:
> Netdev sashiko found a problem with these changes:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126234701.215190-1-zhouer%40gmail.com

Sashiko is right, thanks. I had only looked at advertising reports
queuing the create command again, and missed a connect() that reuses
the hci_conn while hci_conn_timeout() is aborting it.

I reproduced it for both ACL and LE with an emulated controller and a
sleep added to widen the window. In v2, which I will send separately,
hci_acl_create_conn_sync() and hci_le_create_conn_sync() return
-ECANCELED when abort_reason is set, and it no longer happens.

Checking abort_reason in hci_connect_le() and hci_connect_acl() instead
would not be enough: hci_conn_timeout() does not hold hdev->lock, so
abort_reason can still be set right after the check.

Regards,
Enjan
