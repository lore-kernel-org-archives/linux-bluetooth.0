Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546052;
	b=PQEhYk1/zoU3eekH7RGq+40WJcAKfxsWHpYzsfYGWzWkcNwwDzz7pRhK0eZNWxLzEEhh
	 ++KqUjUPvo8UBn6d0BORQs7Z7HFoF0xckcrs1EJJ/PrllAIbQkFqwvYcvDKWonP8s4XfD
	 /MhuJN0tQsnyh2690J1j+YStZdEIdARAdRZudgXzmcpduwdJcORRnM93gUuI7GlhNl7x4
	 P959jBlQEv5AE4mC3JiRw29mpyLyH7DOg73bXcjYKoJ2vyCFqAlFXBymWwj/hbDJ3axGi
	 Pab7/LW2Ad78d4dbUWNaXdYGd4SSVLfDKwFCzvUJONxvq9raApkADSi/VKiuNr+Ur4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=hwDjrANdm7Sf9rgYwkz6E4J72pFHKPW9rh+t5efyI9QEAP1dPxUOkGcQJiRwdFOsq9xA
	 wTp98tr9lMKopURj6JiWvOSpZuPWHz6pWZjNJIupFS4jXKDLEUk5KU7enMh70Xjostz1d
	 bey2plE6AvWpEOlGjkXkxIB3g27syJ7oxt2cX3gR1Vsng7iNZPtfTPn1PoSHDqCkRtrHj
	 MEXLshr6nz7NeUhTPcPk37zD6zaWdm2UeLmjGdWFLJFRYrTGPKj5ndmz7w+j/EAqg8Nyc
	 HZM6VmzwXeClPO/RJyzxPUzrnFgMHsZ97CKAS0QSPiiXoVbH2QC5R+EkhyDn/Wh+GJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3860B606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3860B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2446311eec.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=KcOvkdWbESpXd3MAEu8ZzVzM1aNQtqmD355mSb4jXohqXmW8YVH9bjLngi0AV1W+PZ
         MkNVBdI5NGgR8YF9OQ4elr0oQLN8g11FzYkuj0StGtlx8fTckvuGxIzThEXs8fFyQzz8
         HH5g13jpVGAMVGy7U2Uw+1z8PzWVtdQR+oBK1rnIZ5tZSYmyr1y9sGqELHSSTzSMIO+v
         h49rArcWWqw9HX0mtElxu1QlkzK0cpIX6PyVQJx5NXv/1Zuc52/dGmPx4JRwD+Lnmg0c
         /8h0dX8MW9nhMK0c0aq6tRc/4a5YlJh7JuP4lXDaDlrPvYflsoMdjpp4S+o/+sfsRAkQ
         uMoQ==
X-Forwarded-Encrypted: i=1; AL+hErFzTY9sbM/IoZpCgFdlH3Q9c9AuRNtzY5xDxMvNUzrorpvvkcrR5jbB0iGDAmGxIeKr2UQsNAdScSh68vReYeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQUKb8HAPZsc6RAYYxS+HckdyzNQSi80RZAcwTQNjwsC8d3S7i
	oVR517RzJ/Xv7SWoxbYQGRa7CwRc7KkOvi5l5i9T5iwUx/E/nh6DnrU7
X-Gm-Gg: AZFdTZdhL+SfEt17nrR0cvnZkgpL2RY+ECzcGPFnvUfnpKQPZgx0ED5iE1zV3sOQfIH
	syCvrQqbygVbYcR7gRFXWiQftqmskkdWoLGEgPYg3a3A7aH7Cm27GYT97xzOqgjtPnuYWof6bKO
	Nw9s7SyIWvvtiJ7xcB36EUqeGnVP6/BKGiHQlFRW71BXC0u4b9FfaS5Ap1d6xIZ6MFqNZc2WoCI
	6m5VgFtuLm5FOxMHdv9YivWV+ZvgKM1CeaFSGRF04TCDdmLpUY52CWozhUxgFcxJM8YOJgpjFHn
	BOgs5CFVJmoZVfmBI0Zi8JMc7rch/dIpZPd3UArnsmX4FdLiGjTrKFQ4XUZn2fRlM1w5AWvkiiD
	Us4+NXoEgjE3VRJiyPTDhgzvT0729cLcQcT9L1KpkjMrMch7DsxjoRjPHzb1cfLJFLS/tbJWxH+
	xBosLX2RjhiDgFp8MsyPzFld5v68Gg4srU0NSps2fEdN0+UD1nIahxgA6chrJrzcF8rIu5/5wY3
	SdunC3WeDz7Yrz9xAhfRQUqkIupOlgpr1/uVGaeA66/kB5mP7tnbtKHC1fw0c32BqYSgAT7JV3X
	6WXAj4J6rShhL0fjURe6Q1B72V5Uyt2jK8WvYb7PVwMRJx2U0ny/+DDkm+GsrrW9oOha2+9GHZx
	+5s5FLaofHPMAfHvZtRMzCQqazusB1C0OIF5561aA8/jI7zNRPgijDBFdBGST5rmmgbTjqWNX78
	YHmuojYVqsVpzpy5MT3IPz+GAa/S8YiATPyDr5lMakxXCY/l5ieDV0jy+jVvzT9wz9VHl5DRS35
	DAjlKa5pbGHE3pKFDAubMJYpSIpudhMCiHDdE8kcA6ufoFatF6WStnzJTBgGzGeJLrqK4Ks4Tzm
	vuay0HkKckQzQwPF2g==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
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

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
